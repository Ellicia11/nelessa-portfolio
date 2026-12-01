# Deploying this PHP portfolio to GitHub, TiDB Cloud, and Render

## Before you start
- Use a private GitHub repository if you do not want your source code public.
- Do not commit `.env`, database passwords, or real credentials.
- This project uses PHP PDO with the MySQL driver. The Dockerfile installs `pdo_mysql`.

## 1. TiDB Cloud
1. Create a TiDB Cloud Starter/Essential cluster and a database (for example, `portfolio_db`).
2. Open its connection details and copy the host, port, username, and password.
3. Connect using a MySQL-compatible client and run `database.sql` after selecting `portfolio_db`.
4. Keep TLS enabled. The Render environment variable `DB_SSL_CA` can be set to `/etc/ssl/certs/ca-certificates.crt`.

## 2. GitHub
1. Create a new repository.
2. Upload the contents of this project folder (the `Dockerfile` should be at the repository root).
3. Do not upload `.env` or real passwords.

## 3. Render
1. Choose **New > Web Service**, connect the GitHub repository, and select **Docker** as the runtime.
2. Set the Dockerfile path to `./Dockerfile`.
3. Add these environment variables using values from TiDB Cloud:
   - `DB_HOST` = TiDB host
   - `DB_PORT` = TiDB port (usually 4000 for TiDB Cloud)
   - `DB_NAME` = `portfolio_db` (or your chosen database)
   - `DB_USER` = TiDB username
   - `DB_PASSWORD` = TiDB password
   - `DB_SSL_CA` = `/etc/ssl/certs/ca-certificates.crt`
4. Deploy. Render assigns the public `onrender.com` URL.

## Profile picture uploads
Render's default filesystem is ephemeral. To keep admin-uploaded profile pictures across deploys, attach a persistent disk and mount it at `/var/www/html/uploads`. Persistent disks require a paid Render service. Without a persistent disk, uploaded files can disappear after a deploy or restart.

## Security before going public
- Change the demo admin password immediately. The initial demo login is `admin` / `password`.
- Use a strong unique password.
- Review the public contact details and sample content before publishing.
- Never share your TiDB password in chat or commit it to GitHub.
