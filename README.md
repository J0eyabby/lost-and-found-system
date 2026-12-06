# Lost and Found System

A PHP and MySQL web application for reporting lost and found items, matching claims, messaging claim participants, and administering users and listings.

## Features

- Lost and found item listings with photos and categories
- Search and browse views
- User registration, login, profiles, and password reset
- Found-item claims and ownership verification
- Claim messages and claim feedback
- Item handover and resolution tracking
- User notifications and account status controls
- Admin dashboards for users, items, claims, categories, settings, and activity logs
- Optional SMTP email notifications
- Optional Cloudinary image storage
- Docker and Render deployment support

## Requirements

- PHP 8.2 or newer with `mysqli`
- Apache with `mod_rewrite` or another compatible PHP web server
- MySQL or a MySQL-compatible database
- Composer

For local development, XAMPP provides Apache, PHP, and MySQL. Docker can run the complete application with PHP and Apache.

## Local setup with XAMPP

1. Place the project in `C:\xampp\htdocs\lost_found`.
2. Start Apache and MySQL from the XAMPP control panel.
3. Create a MySQL database named `lost_found`.
4. Configure MySQL for the application.
5. Install PHP dependencies:

   ```powershell
   cd C:\xampp\htdocs\lost_found
   composer install
   ```

6. Open the app at `http://localhost/lost_found/`.

### Local database configuration

The application defaults to:

- Host: `127.0.0.1`
- Port: `3306`
- Username: `root`
- Password: empty
- Database: `lost_found`

To use different credentials, create `config.local.php` in the project root:

```php
<?php
$host = "127.0.0.1";
$username = "root";
$password = "your_database_password";
$database = "lost_found";
$port = 3306;

$mail_host = "smtp.gmail.com";
$mail_port = 587;
$mail_username = "your-email@example.com";
$mail_password = "your_smtp_app_password";
$mail_encryption = "tls";
```

`config.local.php` is ignored by Git and is blocked from direct HTTP access by `.htaccess`.

Environment variables are read before `config.local.php` is loaded. If `config.local.php` sets a value, it replaces the corresponding environment variable. The application does not automatically parse a `.env` file, so use environment variables or `config.local.php` for local Apache runs.

## Database setup

The repository includes SQL scripts for optional and extended tables and schema changes. Apply the scripts required for the features you use after the application's base tables (`users`, `items`, `claims`, and related tables) exist.

For example:

```powershell
Get-Content profile_schema.sql, settings_schema.sql, advanced_settings_schema.sql |
    mysql -h 127.0.0.1 -P 3306 -u root lost_found
```

On Docker or hosted databases, run the SQL scripts against the target database using your database client or deployment tooling. Review a script before running it, as some scripts alter existing tables.

## Environment variables

Copy `.env.example` to `.env` as a configuration reference. See `.env.example` for all supported names.

| Variable | Purpose | Default |
| --- | --- | --- |
| `DB_HOST` | MySQL host | `127.0.0.1` |
| `DB_PORT` | MySQL port | `3306` |
| `DB_USERNAME` | MySQL username | `root` |
| `DB_PASSWORD` | MySQL password | Empty |
| `DB_DATABASE` | MySQL database name | `lost_found` |
| `MAIL_HOST` | SMTP host | `smtp.gmail.com` |
| `MAIL_PORT` | SMTP port | `587` |
| `MAIL_USERNAME` | SMTP username | Empty |
| `MAIL_PASSWORD` | SMTP password or app password | Empty |
| `MAIL_ENCRYPTION` | SMTP encryption | `tls` |
| `CLOUDINARY_CLOUD_NAME` | Cloudinary cloud name | Empty |
| `CLOUDINARY_API_KEY` | Cloudinary API key | Empty |
| `CLOUDINARY_API_SECRET` | Cloudinary API secret | Empty |
| `APP_BASE_URL` | Public application base URL | Not set |

Never commit real passwords, API keys, SMTP app passwords, or database credentials.

## Docker

Build and run the application:

```powershell
docker build -t lost-found .
docker run --rm -p 8080:80 `
  -e DB_HOST=host.docker.internal `
  -e DB_PORT=3306 `
  -e DB_USERNAME=root `
  -e DB_PASSWORD=your_database_password `
  -e DB_DATABASE=lost_found `
  -e MAIL_HOST=smtp.gmail.com `
  -e MAIL_PORT=587 `
  -e MAIL_USERNAME=your-email@example.com `
  -e MAIL_PASSWORD=your_smtp_app_password `
  -e MAIL_ENCRYPTION=tls `
  lost-found
```

Open `http://localhost:8080/`.

The Docker image enables Apache rewrites and installs the PHP MySQL and ZIP extensions. Uploaded files are stored in `uploads/`; mount that directory as a persistent volume in production.

## Render

The repository includes `render.yaml` for deployment as a Docker web service. Configure all `sync: false` environment variables in the Render dashboard, including database credentials and Cloudinary/SMTP credentials.

Set `APP_BASE_URL` to the deployed public URL. Use a persistent disk or external object storage for uploads because container filesystems are ephemeral.

## Main routes

| Page | Purpose |
| --- | --- |
| `index.php` | Home page and recently reported items |
| `all_items.php` | Browse and search items |
| `lost_items.php` | Lost-item listings |
| `found_items.php` | Found-item listings |
| `report_item.php` | Report a lost or found item |
| `item.php` | Item details |
| `claim_item.php` | Submit an ownership claim |
| `my_claims.php` | View claims submitted by the user |
| `my_items.php` | Manage reports by the user |
| `dashboard.php` | User dashboard |
| `admin.php` | Administrative dashboard |
| `api/index.php` | Runtime/API health check |

## Development notes

- PHP source files are in the project root; there is no framework or build step.
- Static styles and scripts are in `css/` and root-level JavaScript files.
- Upload handling uses `uploads/` and `uploads/profiles/`.
- Composer dependencies are in `vendor/`; use `composer install` rather than editing vendor files.
- SQL migration scripts are supplementary; they do not replace a complete base database schema.

## Security

Before deploying or sharing the repository, rotate any credentials that may have been previously committed or stored in local configuration. Keep database passwords, SMTP app passwords, Cloudinary secrets, and backup files outside source control.
