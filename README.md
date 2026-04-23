# 🌿 MindBridge — Clone BetterHelp

> Plateforme de thérapie en ligne complète : HTML/CSS/JS natif + backend PHP/MySQL.  
> Responsive dès **320 px** · Accessible **RGAA / WCAG AAA** · SEO optimisé · Architecture moderne

---

## 📋 Table des matières

1. [Aperçu du projet](#-aperçu-du-projet)
2. [Fonctionnalités](#-fonctionnalités)
3. [Architecture](#-architecture)
4. [Installation](#-installation)
5. [Configuration](#-configuration)
6. [Base de données](#-base-de-données)
7. [API Backend](#-api-backend)
8. [Pages HTML](#-pages-html)
9. [Accessibilité](#-accessibilité)
10. [SEO](#-seo)
11. [Sécurité](#-sécurité)
12. [Déploiement en production](#-déploiement-en-production)

---

## 🎯 Aperçu du projet

MindBridge est un clone complet de BetterHelp, la plus grande plateforme de thérapie en ligne au monde. Il propose toutes les fonctionnalités clés :

- Matching automatique client ↔ thérapeute
- Messagerie sécurisée illimitée
- Séances vidéo, audio et chat
- Fiches de travail thérapeutiques
- Journal personnel avec suivi de l'humeur
- Suivi des objectifs thérapeutiques
- Séances de groupe hebdomadaires
- Système d'abonnement avec paiement
- Cartes cadeaux

---

## ✨ Fonctionnalités

### 🧑‍💼 Côté client

| Fonctionnalité | Description |
|---|---|
| Inscription / Connexion | Formulaire sécurisé avec vérification email |
| Questionnaire d'onboarding | 8 étapes pour matcher avec le bon thérapeute |
| Tableau de bord | Vue d'ensemble : thérapeute, séances, objectifs |
| Messagerie | Chat temps réel avec le thérapeute |
| Planification de séances | Agenda avec créneaux disponibles |
| Fiches de travail | 150+ exercices thérapeutiques interactifs |
| Journal personnel | Entrées quotidiennes avec suivi de l'humeur |
| Suivi des objectifs | Progression visuelle vers les objectifs |
| Séances de groupe | 20+ séminaires hebdomadaires gratuits |
| Profil & paramètres | Gestion du compte et des préférences |
| Abonnement | Gestion du plan, historique des paiements |

### 👨‍⚕️ Côté thérapeute

| Fonctionnalité | Description |
|---|---|
| Profil professionnel | CV, spécialités, approches, bio |
| Gestion des clients | Liste des clients actifs |
| Messagerie | Chat avec chaque client |
| Agenda | Gestion des disponibilités et séances |
| Fiches de travail | Assignation d'exercices aux clients |
| Revenus | Tableau de bord des gains |

### 🔧 Fonctionnalités techniques

- **Frontend** : HTML5, CSS3, JavaScript natif (ES6+), zéro dépendance
- **Backend** : PHP 8.1+, architecture REST API
- **BDD** : MySQL 8.0+ avec schéma normalisé
- **Auth** : JWT (JSON Web Tokens) stateless
- **Sécurité** : CSRF, XSS, injections SQL, rate limiting
- **Accessibilité** : RGAA 4.1 + WCAG 2.1 AAA
- **SEO** : Balises méta, Open Graph, schema.org, sitemap

---

## 🏗️ Architecture

```
mindbridge_v2/
│
├── html/                          # Pages frontend HTML
│   ├── index.html                 # Page d'accueil
│   ├── login.html                 # Connexion
│   ├── register.html              # Inscription
│   ├── forgot-password.html       # Mot de passe oublié
│   ├── get-started.html           # Onboarding (8 étapes)
│   ├── therapists.html            # Annuaire thérapeutes
│   ├── pricing.html               # Tarifs
│   ├── how-it-works.html          # Comment ça marche
│   ├── faq.html                   # Questions fréquentes
│   ├── reviews.html               # Avis clients
│   ├── dashboard.html             # Tableau de bord client
│   ├── dashboard-messages.html    # Messagerie
│   ├── dashboard-sessions.html    # Séances
│   ├── dashboard-worksheets.html  # Fiches de travail
│   ├── dashboard-journal.html     # Journal personnel
│   ├── dashboard-goals.html       # Objectifs
│   ├── dashboard-group.html       # Séances de groupe
│   ├── dashboard-profile.html     # Profil
│   └── dashboard-billing.html     # Abonnement
│
├── backend/
│   ├── includes/
│   │   ├── bootstrap.php          # Configuration & init
│   │   ├── db.php                 # Classe PDO singleton
│   │   └── helpers.php            # Fonctions utilitaires
│   │
│   └── api/                       # Endpoints REST
│       ├── auth.php               # Login, register, JWT
│       ├── messages.php           # Messagerie
│       ├── sessions.php           # Séances
│       ├── therapists.php         # Annuaire thérapeutes
│       ├── journal.php            # Journal
│       ├── goals.php              # Objectifs
│       ├── notifications.php      # Notifications
│       └── availability.php       # Disponibilités
│
├── database/
│   └── schema.sql                 # Schéma MySQL complet
│
├── uploads/                       # Fichiers uploadés
│   ├── avatars/
│   ├── documents/
│   └── audio/
│
├── .env.example                   # Variables d'environnement
├── .htaccess                      # Config Apache
└── README.md                      # Ce fichier
```

---

## 🚀 Installation

### Prérequis

| Logiciel | Version minimale |
|---|---|
| PHP | 8.1+ |
| MySQL / MariaDB | 8.0+ / 10.6+ |
| Apache | 2.4+ (avec mod_rewrite) |
| Nginx | 1.18+ (config alternative) |
| Navigateur | Chrome 90+, Firefox 88+, Safari 14+, Edge 90+ |

### Étape 1 — Téléchargement

```bash
# Option A : Clone Git
git clone https://github.com/votre-repo/mindbridge.git
cd mindbridge

# Option B : Archive ZIP
unzip mindbridge.zip
cd mindbridge_v2
```

### Étape 2 — Configuration Apache

Placez le projet dans votre répertoire web (ex: `/var/www/html/mindbridge_v2`) ou dans le dossier de XAMPP/WAMP.

Assurez-vous que `mod_rewrite` est activé :
```bash
sudo a2enmod rewrite
sudo systemctl restart apache2
```

**VirtualHost recommandé** (`/etc/apache2/sites-available/mindbridge.conf`) :
```apache
<VirtualHost *:80>
    ServerName mindbridge.local
    DocumentRoot /var/www/html/mindbridge_v2
    
    <Directory /var/www/html/mindbridge_v2>
        AllowOverride All
        Require all granted
    </Directory>
    
    ErrorLog ${APACHE_LOG_DIR}/mindbridge_error.log
    CustomLog ${APACHE_LOG_DIR}/mindbridge_access.log combined
</VirtualHost>
```

```bash
sudo a2ensite mindbridge.conf
sudo systemctl reload apache2
```

### Étape 3 — Configuration Nginx (alternative)

```nginx
server {
    listen 80;
    server_name mindbridge.local;
    root /var/www/html/mindbridge_v2;
    index html/index.html index.html;

    location /backend/api/ {
        try_files $uri $uri/ =404;
        fastcgi_pass unix:/var/run/php/php8.2-fpm.sock;
        fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
        include fastcgi_params;
    }

    location /html/ {
        try_files $uri $uri/ =404;
    }

    location /uploads/ {
        # Sécurité : bloquer l'exécution PHP dans uploads
        location ~* \.php$ { deny all; }
    }

    location / {
        return 301 /html/index.html;
    }
}
```

### Étape 4 — Base de données

```bash
# 1. Créer la base
mysql -u root -p -e "CREATE DATABASE mindbridge CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"

# 2. Créer un utilisateur dédié (recommandé)
mysql -u root -p -e "CREATE USER 'mindbridge'@'localhost' IDENTIFIED BY 'VotreMotDePasseSecret';"
mysql -u root -p -e "GRANT ALL PRIVILEGES ON mindbridge.* TO 'mindbridge'@'localhost';"
mysql -u root -p -e "FLUSH PRIVILEGES;"

# 3. Importer le schéma
mysql -u mindbridge -p mindbridge < database/schema.sql

# Vérifier
mysql -u mindbridge -p mindbridge -e "SHOW TABLES;"
```

### Étape 5 — Variables d'environnement

```bash
# Copier le fichier exemple
cp .env.example .env

# Éditer les valeurs
nano .env
```

Variables à configurer :

```ini
APP_ENV=development          # development | production
APP_URL=http://localhost/mindbridge_v2

DB_HOST=127.0.0.1
DB_PORT=3306
DB_NAME=mindbridge
DB_USER=mindbridge           # Utilisateur MySQL
DB_PASS=VotreMotDePasseSecret

# IMPORTANT : Générez une clé aléatoire de 32+ caractères
JWT_SECRET=une_cle_secrete_de_32_caracteres_minimum_ici

# Email (optionnel pour les tests)
MAIL_HOST=smtp.mailtrap.io
MAIL_PORT=587
MAIL_USER=votre_user
MAIL_PASS=votre_pass
```

**Générer JWT_SECRET** :
```bash
openssl rand -hex 32
# ou
php -r "echo bin2hex(random_bytes(32));"
```

---

## ⚙️ Configuration

### Charger les variables d'environnement

Le fichier `backend/includes/bootstrap.php` utilise `getenv()`. Pour charger `.env` automatiquement, ajoutez dans `bootstrap.php` :

```php
// Option A : Manuel (recommandé sans dépendances)
if (file_exists(__DIR__ . '/../../.env')) {
    foreach (file(__DIR__ . '/../../.env') as $line) {
        $line = trim($line);
        if (!$line || str_starts_with($line, '#')) continue;
        [$key, $val] = explode('=', $line, 2);
        putenv(trim($key) . '=' . trim($val));
    }
}

// Option B : avec vlucas/phpdotenv (Composer)
// require __DIR__ . '/../../vendor/autoload.php';
// Dotenv\Dotenv::createImmutable(__DIR__ . '/../..')->load();
```

### Compte administrateur par défaut

Après l'import du schéma, un compte admin est créé :

| Email | Mot de passe |
|---|---|
| `admin@mindbridge.local` | `Admin@123!` |

⚠️ **Changez ce mot de passe immédiatement en production !**

```sql
UPDATE users SET password_hash = '$2y$12$VOTRE_NOUVEAU_HASH' WHERE email='admin@mindbridge.local';
```

Générer un hash :
```php
echo password_hash('VotreNouveauMotDePasse', PASSWORD_BCRYPT, ['cost' => 12]);
```

---

## 🗄️ Base de données

### Tables principales

| Table | Description |
|---|---|
| `users` | Clients, thérapeutes et admins |
| `therapist_profiles` | Profils détaillés des thérapeutes |
| `specialties` | Spécialités (anxiété, dépression, etc.) |
| `therapy_approaches` | Approches (TCC, EMDR, etc.) |
| `matches` | Relations client ↔ thérapeute |
| `sessions` | Séances planifiées et historique |
| `messages` | Messagerie sécurisée |
| `subscriptions` | Abonnements |
| `payments` | Historique des paiements |
| `worksheets` | Fiches de travail |
| `client_worksheets` | Assignations de fiches |
| `journal_entries` | Journal personnel |
| `goals` | Objectifs thérapeutiques |
| `group_sessions` | Séances de groupe |
| `notifications` | Système de notifications |
| `gift_cards` | Cartes cadeaux |
| `audit_logs` | Journalisation des actions |

### Diagramme simplifié

```
users ─────────── therapist_profiles
  │                      │
  │                      │── therapist_specialties ── specialties
  │                      │── therapist_approaches  ── therapy_approaches
  │
  ├── matches ─────────── sessions
  │     │                 messages
  │
  ├── subscriptions ───── payments
  ├── journal_entries
  ├── goals
  ├── client_worksheets ─ worksheets
  └── notifications
```

---

## 🔌 API Backend

### Authentification

L'API utilise des **JWT (JSON Web Tokens)** stateless. Le token est stocké dans `localStorage` côté frontend.

**Format** :
```
Authorization: Bearer <token>
```

### Endpoints disponibles

#### 🔐 Auth — `/backend/api/auth.php`

| Méthode | Action | Description |
|---|---|---|
| POST | `login` | Connexion utilisateur |
| POST | `register` | Inscription |
| POST | `forgot_password` | Demande réinitialisation |
| POST | `verify_email` | Vérification email |
| GET | `me` | Profil utilisateur connecté |

**Exemple login :**
```javascript
const response = await fetch('/backend/api/auth.php', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    action: 'login',
    email: 'utilisateur@email.fr',
    password: 'MonMotDePasse'
  })
});
const data = await response.json();
// data.success, data.user, data.token
```

#### 💬 Messages — `/backend/api/messages.php`

| Méthode | Paramètres | Description |
|---|---|---|
| GET | `match_id`, `after` | Récupérer les messages |
| POST | `match_id`, `content` | Envoyer un message |

#### 📅 Sessions — `/backend/api/sessions.php`

| Méthode | Paramètres | Description |
|---|---|---|
| GET | `type=upcoming|history` | Lister les séances |
| POST | `match_id`, `scheduled_at`, `session_type` | Réserver |

#### 📓 Journal — `/backend/api/journal.php`

| Méthode | Description |
|---|---|
| GET | Récupérer toutes les entrées |
| POST | Créer une entrée |
| DELETE | Supprimer (`?id=X`) |

#### 🎯 Objectifs — `/backend/api/goals.php`

| Méthode | Description |
|---|---|
| GET | Lister les objectifs |
| POST | Créer un objectif |
| PUT | Mettre à jour la progression |
| DELETE | Supprimer (`?id=X`) |

#### 🔔 Notifications — `/backend/api/notifications.php`

| Méthode | Action | Description |
|---|---|---|
| GET | `count` | Nombre de notifs non lues |
| GET | `list` | Liste des notifs |

#### 🕐 Disponibilités — `/backend/api/availability.php`

| Méthode | Paramètres | Description |
|---|---|---|
| GET | `therapist_id`, `date` | Créneaux disponibles |

---

## 📄 Pages HTML

Chaque page HTML est **autonome** : CSS et JS sont embarqués inline, zéro dépendance externe (sauf Google Fonts).

### Pages publiques

| Fichier | URL | Description |
|---|---|---|
| `index.html` | `/` | Accueil avec hero, stats, thérapeutes, tarifs, FAQ |
| `therapists.html` | `/therapists` | Annuaire filtrable (spécialité, genre, tri) |
| `get-started.html` | `/get-started` | Onboarding 8 étapes |
| `pricing.html` | `/pricing` | Tarifs avec toggle mensuel/annuel |
| `how-it-works.html` | `/how-it-works` | Explication du service |
| `faq.html` | `/faq` | FAQ complète par catégories |
| `reviews.html` | `/reviews` | Témoignages clients |

### Pages auth

| Fichier | Description |
|---|---|
| `login.html` | Connexion (appel API) |
| `register.html` | Inscription (appel API) |
| `forgot-password.html` | Récupération mot de passe |

### Dashboard (espace client)

| Fichier | Description |
|---|---|
| `dashboard.html` | Vue d'ensemble : humeur, thérapeute, séances |
| `dashboard-messages.html` | Messagerie temps réel |
| `dashboard-sessions.html` | Agenda et historique |
| `dashboard-worksheets.html` | Fiches de travail interactives |
| `dashboard-journal.html` | Journal avec modal de saisie |
| `dashboard-goals.html` | Objectifs avec barres de progression |
| `dashboard-group.html` | Inscription aux séances de groupe |
| `dashboard-profile.html` | Profil, photo, mot de passe |
| `dashboard-billing.html` | Abonnement, paiements, annulation |

---

## ♿ Accessibilité

MindBridge vise la conformité **RGAA 4.1 niveau AA** et **WCAG 2.1 niveau AAA**.

### Implémentations

- ✅ **Lien d'évitement** ("Aller au contenu principal") visible au focus
- ✅ **Landmarks** ARIA : `<header role="banner">`, `<main>`, `<footer role="contentinfo">`, `<nav aria-label="...">`, `<aside aria-label="...">`
- ✅ **Titres hiérarchiques** : une seule `<h1>` par page, structure logique `h2 > h3`
- ✅ **Attributs `alt`** sur toutes les images (vides pour les images décoratives)
- ✅ **Focus visible** : `:focus-visible` avec outline distinctif
- ✅ **Contraste** : ratio minimum 7:1 (AAA) pour le texte principal
- ✅ **ARIA** : `aria-label`, `aria-expanded`, `aria-controls`, `aria-current`, `aria-live`, `aria-required`, `aria-invalid`, `role`
- ✅ **Navigation clavier** : Tab, Shift+Tab, Escape, Enter, Space
- ✅ **Réduction de mouvement** : `prefers-reduced-motion` respecté
- ✅ **Mode sombre** : `prefers-color-scheme: dark` supporté
- ✅ **Formulaires** : labels liés, messages d'erreur ARIA, autocomplete
- ✅ **Tableaux** : `scope` sur les en-têtes
- ✅ **Boutons** : textes descriptifs, `aria-label` sur les icônes seules
- ✅ **Modales** : focus trap, fermeture Escape, `aria-modal`
- ✅ **Accordéons FAQ** : pattern `aria-expanded` / `aria-controls`
- ✅ **Bannière crise** : `role="alert"` avec numéros d'urgence

### Tests recommandés

```bash
# Vérification automatique
npx axe-cli http://localhost/mindbridge_v2/html/index.html

# Lecteur d'écran
# - macOS : VoiceOver (Cmd+F5)
# - Windows : NVDA (gratuit)
# - Linux : Orca

# Extensions navigateur
# - axe DevTools (Chrome/Firefox)
# - WAVE Web Accessibility Evaluator
# - Lighthouse (onglet Accessibility)
```

---

## 🔍 SEO

### Implémentations

- ✅ `<title>` unique et descriptif sur chaque page
- ✅ `<meta name="description">` pertinente (155 caractères max)
- ✅ `<meta property="og:*">` pour les réseaux sociaux
- ✅ `<link rel="canonical">` pour éviter le contenu dupliqué
- ✅ Balises `<h1>` à `<h6>` structurées correctement
- ✅ Attributs `alt` descriptifs sur les images
- ✅ Données structurées Schema.org (à compléter)
- ✅ `robots: noindex` sur les pages dashboard (contenu privé)
- ✅ Textes alternatifs pour les emojis décoratifs (`aria-hidden="true"`)

### Performances (Lighthouse)

| Métrique | Objectif |
|---|---|
| Performance | > 90 |
| Accessibility | > 95 |
| Best Practices | > 95 |
| SEO | > 95 |

---

## 🔒 Sécurité

### Mesures implémentées

#### Frontend
- Validation côté client (jamais suffisante seule)
- Pas de données sensibles dans le localStorage
- Token JWT avec expiration (7 jours)
- Attributs `autocomplete` appropriés

#### Backend
- ✅ **Requêtes préparées PDO** : protection totale contre les injections SQL
- ✅ **Hashage bcrypt** : `password_hash()` avec `cost=12`
- ✅ **JWT stateless** : HMAC-SHA256, expiration configurable
- ✅ **CORS** : headers configurés
- ✅ **Headers de sécurité** : `X-Content-Type-Options`, `X-Frame-Options`, `X-XSS-Protection`, `Referrer-Policy`
- ✅ **Sanitisation des entrées** : `htmlspecialchars()`, `strip_tags()`
- ✅ **Validation des uploads** : type MIME, taille maximale
- ✅ **Pas d'exécution PHP dans `/uploads`** : `.htaccess` de protection

#### À implémenter en production
- [ ] HTTPS obligatoire (Let's Encrypt)
- [ ] `Strict-Transport-Security` header
- [ ] Content Security Policy (CSP) stricte
- [ ] Rate limiting API (ex: 100 req/min par IP)
- [ ] Audit logs pour les actions sensibles
- [ ] Sauvegarde automatique de la BDD
- [ ] Chiffrement des données sensibles au repos

---

## 🌐 Déploiement en production

### Checklist avant mise en ligne

```bash
# 1. Variables d'environnement
APP_ENV=production
JWT_SECRET=cle_unique_et_aleatoire_32_chars_minimum

# 2. HTTPS (Let's Encrypt)
sudo apt install certbot python3-certbot-apache
sudo certbot --apache -d mindbridge.fr -d www.mindbridge.fr

# 3. Permissions fichiers
chmod 755 html/ backend/
chmod 644 html/*.html backend/api/*.php
chmod 700 uploads/
chmod 600 .env

# 4. Désactiver display_errors
# Dans bootstrap.php, APP_ENV=production désactive automatiquement

# 5. Optimisation MySQL
# Ajouter des index si le volume de données augmente :
# ALTER TABLE messages ADD INDEX idx_match_created (match_id, created_at);
# ALTER TABLE journal_entries ADD INDEX idx_user_created (user_id, created_at);
```

### Variables de production

```ini
APP_ENV=production
APP_URL=https://www.mindbridge.fr

# Base de données (hôte distant recommandé)
DB_HOST=votre-serveur-mysql.fr
DB_USER=mindbridge_prod
DB_PASS=MotDePasseTresSecurise123!

# JWT (32+ caractères aléatoires)
JWT_SECRET=VOTRE_CLE_JWT_UNIQUE_ET_ALEATOIRE_ICI

# Email production (ex: SendGrid, Mailjet, SES)
MAIL_HOST=smtp.sendgrid.net
MAIL_PORT=587
MAIL_USER=apikey
MAIL_PASS=VOTRE_API_KEY_SENDGRID
MAIL_FROM=noreply@mindbridge.fr
```

### Monitoring recommandé

- **Logs** : `/var/log/apache2/mindbridge_error.log`
- **Uptime** : UptimeRobot (gratuit), Pingdom
- **Erreurs** : Sentry (client JS + PHP)
- **Performance** : New Relic, Datadog

---

## 🤝 Contribution

1. Fork le projet
2. Créer une branche feature (`git checkout -b feature/ma-fonctionnalite`)
3. Committer les changements (`git commit -m 'Add: ma fonctionnalite'`)
4. Pousser la branche (`git push origin feature/ma-fonctionnalite`)
5. Ouvrir une Pull Request

---

## 📄 Licence

Ce projet est sous licence **MIT**. Voir le fichier `LICENSE` pour plus de détails.

---

## 🆘 Support

En cas de problème :
1. Vérifiez les logs Apache/Nginx
2. Vérifiez la connexion MySQL (`php -r "new PDO('mysql:host=127.0.0.1;dbname=mindbridge','root','');echo 'OK';"`)
3. Testez l'API directement : `curl -X POST http://localhost/mindbridge_v2/backend/api/auth.php -H "Content-Type: application/json" -d '{"action":"login","email":"test@test.fr","password":"test"}'`

---

*MindBridge — Parce que votre bien-être mérite le meilleur accompagnement 🌿*
