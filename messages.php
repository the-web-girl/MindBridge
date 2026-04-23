<?php
header('Content-Type: application/json; charset=UTF-8');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST, GET, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization');
if ($_SERVER['REQUEST_METHOD']==='OPTIONS'){http_response_code(204);exit;}
require_once __DIR__.'/../includes/bootstrap.php';

function json(array $d):never{echo json_encode($d,JSON_UNESCAPED_UNICODE);exit;}
function requireAuth():int{
    $auth=$_SERVER['HTTP_AUTHORIZATION']??'';
    if(!$auth||!str_starts_with($auth,'Bearer ')){http_response_code(401);json(['error'=>'Non authentifié']);}
    $token=substr($auth,7);[$payload,$sig]=explode('.',$token,2)+[null,null];
    if(!$payload||hash_hmac('sha256',$payload,JWT_SECRET)!==$sig){http_response_code(401);json(['error'=>'Token invalide']);}
    $data=json_decode(base64_decode($payload),true);
    if(!$data||$data['exp']<time()){http_response_code(401);json(['error'=>'Token expiré']);}
    return (int)$data['uid'];
}

$userId = requireAuth();

if ($_SERVER['REQUEST_METHOD']==='GET') {
    $matchId = (int)($_GET['match_id']??0);
    $after   = (int)($_GET['after']??0);
    if (!$matchId) {json(['success'=>false,'message'=>'match_id requis']);}
    $match = DB::fetchOne("SELECT id FROM matches WHERE id=? AND (client_id=? OR therapist_id=?)",[$matchId,$userId,$userId]);
    if (!$match) {http_response_code(403);json(['error'=>'Accès refusé']);}
    $msgs = DB::fetchAll("SELECT m.*,u.first_name AS sender_name,u.avatar FROM messages m
        JOIN users u ON u.id=m.sender_id WHERE m.match_id=? AND m.id>? AND m.is_deleted=0
        ORDER BY m.created_at ASC",[$matchId,$after]);
    foreach($msgs as &$msg) {
        $msg['time_ago'] = timeAgo($msg['created_at']);
        $msg['time_fmt'] = date('H:i',strtotime($msg['created_at']));
    }
    DB::query("UPDATE messages SET is_read=1,read_at=NOW() WHERE match_id=? AND sender_id!=? AND is_read=0",[$matchId,$userId]);
    json(['success'=>true,'messages'=>$msgs]);
}

if ($_SERVER['REQUEST_METHOD']==='POST') {
    $input = json_decode(file_get_contents('php://input'),true);
    $matchId = (int)($input['match_id']??0);
    $content = trim($input['content']??'');
    if (!$matchId||!$content) {json(['success'=>false,'message'=>'Données manquantes']);}
    if (strlen($content)>5000) {json(['success'=>false,'message'=>'Message trop long']);}
    $match = DB::fetchOne("SELECT id FROM matches WHERE id=? AND (client_id=? OR therapist_id=?) AND status='active'",[$matchId,$userId,$userId]);
    if (!$match) {http_response_code(403);json(['error'=>'Accès refusé']);}
    $id = DB::insert('messages',['match_id'=>$matchId,'sender_id'=>$userId,'content'=>htmlspecialchars($content,ENT_QUOTES,'UTF-8'),'type'=>'text']);
    $msg = DB::fetchOne("SELECT m.*,u.first_name AS sender_name,u.avatar FROM messages m JOIN users u ON u.id=m.sender_id WHERE m.id=?",[$id]);
    $msg['time_ago'] = timeAgo($msg['created_at']);
    json(['success'=>true,'message'=>$msg]);
}

http_response_code(405); json(['error'=>'Méthode non autorisée']);
