<?php
header('Content-Type: application/json; charset=UTF-8');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST, GET, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization');
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') { http_response_code(204); exit; }

require_once __DIR__ . '/../includes/bootstrap.php';

$input = json_decode(file_get_contents('php://input'), true);
$action = $input['action'] ?? $_GET['action'] ?? '';

switch ($action) {
    case 'login':
        $email    = strtolower(trim($input['email'] ?? ''));
        $password = $input['password'] ?? '';
        if (!$email || !$password) { json(['success'=>false,'message'=>'Email et mot de passe requis.']); }
        $user = DB::fetchOne("SELECT * FROM users WHERE email=? AND is_active=1", [$email]);
        if (!$user || !password_verify($password, $user['password_hash'])) {
            json(['success'=>false,'message'=>'Email ou mot de passe incorrect.']);
        }
        if (!$user['is_verified']) {
            json(['success'=>false,'message'=>'Veuillez vérifier votre email avant de vous connecter.']);
        }
        DB::update('users', ['last_login'=>date('Y-m-d H:i:s')], 'id=?', [$user['id']]);
        $token = generateToken($user['id']);
        unset($user['password_hash']);
        json(['success'=>true,'user'=>$user,'token'=>$token]);
        break;

    case 'register':
        $email     = strtolower(trim($input['email'] ?? ''));
        $password  = $input['password'] ?? '';
        $firstName = trim($input['first_name'] ?? '');
        $lastName  = trim($input['last_name'] ?? '');
        if (!$email || !$password || !$firstName || !$lastName) {
            json(['success'=>false,'message'=>'Tous les champs sont obligatoires.']);
        }
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) { json(['success'=>false,'message'=>'Email invalide.']); }
        if (strlen($password) < 8) { json(['success'=>false,'message'=>'Mot de passe trop court (min. 8 caractères).']); }
        if (DB::fetchColumn("SELECT COUNT(*) FROM users WHERE email=?", [$email])) {
            json(['success'=>false,'message'=>'Cette adresse email est déjà utilisée.']);
        }
        DB::beginTransaction();
        try {
            $userId = DB::insert('users', [
                'uuid'          => generateUuid(),
                'email'         => $email,
                'password_hash' => password_hash($password, PASSWORD_BCRYPT, ['cost'=>12]),
                'role'          => 'client',
                'first_name'    => htmlspecialchars($firstName),
                'last_name'     => htmlspecialchars($lastName),
            ]);
            $verifyToken = bin2hex(random_bytes(32));
            DB::insert('email_verifications', [
                'user_id'    => $userId,
                'token'      => $verifyToken,
                'expires_at' => date('Y-m-d H:i:s', time() + 86400),
            ]);
            DB::commit();
            // TODO: envoyer email de vérification
            json(['success'=>true,'message'=>'Compte créé ! Vérifiez votre email.']);
        } catch (Exception $e) {
            DB::rollback();
            json(['success'=>false,'message'=>'Erreur lors de l\'inscription.']);
        }
        break;

    case 'forgot_password':
        $email = strtolower(trim($input['email'] ?? ''));
        if (filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $user = DB::fetchOne("SELECT id FROM users WHERE email=? AND is_active=1", [$email]);
            if ($user) {
                $token = bin2hex(random_bytes(32));
                DB::insert('password_resets', [
                    'email' => $email, 'token' => $token,
                    'expires_at' => date('Y-m-d H:i:s', time() + 3600),
                ]);
                // TODO: Mailer::sendPasswordReset($email, $token);
            }
        }
        json(['success'=>true]); // Toujours succès pour ne pas divulguer les emails
        break;

    case 'verify_email':
        $token = $input['token'] ?? '';
        $record = DB::fetchOne("SELECT * FROM email_verifications WHERE token=? AND expires_at > NOW() AND used_at IS NULL", [$token]);
        if (!$record) { json(['success'=>false,'message'=>'Lien invalide ou expiré.']); }
        DB::update('users', ['is_verified'=>1,'email_verified_at'=>date('Y-m-d H:i:s')], 'id=?', [$record['user_id']]);
        DB::update('email_verifications', ['used_at'=>date('Y-m-d H:i:s')], 'id=?', [$record['id']]);
        json(['success'=>true,'message'=>'Email vérifié avec succès.']);
        break;

    case 'me':
        $userId = requireAuth();
        $user = DB::fetchOne("SELECT id,uuid,email,role,first_name,last_name,avatar,timezone,language FROM users WHERE id=?", [$userId]);
        json(['success'=>true,'user'=>$user]);
        break;

    default:
        http_response_code(400);
        json(['success'=>false,'message'=>'Action inconnue.']);
}

function json(array $data): never {
    echo json_encode($data, JSON_UNESCAPED_UNICODE|JSON_UNESCAPED_SLASHES);
    exit;
}
function generateToken(int $userId): string {
    $payload = base64_encode(json_encode(['uid'=>$userId,'exp'=>time()+604800,'iat'=>time()]));
    $sig     = hash_hmac('sha256', $payload, JWT_SECRET);
    return $payload.'.'.$sig;
}
function requireAuth(): int {
    $auth = $_SERVER['HTTP_AUTHORIZATION'] ?? '';
    if (!$auth || !str_starts_with($auth, 'Bearer ')) {
        http_response_code(401);
        echo json_encode(['error'=>'Non authentifié']);
        exit;
    }
    $token = substr($auth, 7);
    [$payload, $sig] = explode('.', $token, 2) + [null, null];
    if (!$payload || hash_hmac('sha256', $payload, JWT_SECRET) !== $sig) {
        http_response_code(401);
        echo json_encode(['error'=>'Token invalide']);
        exit;
    }
    $data = json_decode(base64_decode($payload), true);
    if (!$data || $data['exp'] < time()) {
        http_response_code(401);
        echo json_encode(['error'=>'Token expiré']);
        exit;
    }
    return (int)$data['uid'];
}
function generateUuid(): string {
    return sprintf('%04x%04x-%04x-%04x-%04x-%04x%04x%04x',
        mt_rand(0,0xffff),mt_rand(0,0xffff),mt_rand(0,0xffff),
        mt_rand(0,0x0fff)|0x4000,mt_rand(0,0x3fff)|0x8000,
        mt_rand(0,0xffff),mt_rand(0,0xffff),mt_rand(0,0xffff));
}
