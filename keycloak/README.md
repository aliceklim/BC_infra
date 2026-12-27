# Login server (local only)

Keycloak handles sign up, login and passwords. Mailpit catches all emails, so nothing is really sent.

## Start

```bash
./setup.sh
docker compose up -d
```

The first start takes about a minute.

| Page | Address |
|---|---|
| Your account (log in, sign up) | http://localhost:8180/realms/bootcamp/account |
| Emails | http://localhost:8025 |
| Keycloak admin | http://localhost:8180/admin (user `admin`, password in `.env`) |

Stop with `docker compose stop`. `docker compose down -v` also deletes all Keycloak users.

## Alice and Bob

They have the same IDs as in the `users` table of `user_service`, and no password yet. To choose one, click
**Forgot password?** on the login page, enter `alice@example.com` or `bob@example.com`, and open the email in Mailpit.

## Settings

`realm/bootcamp-realm.json` is only read when the `bootcamp` realm does not exist yet. Later changes to the file
do not reach a running Keycloak.

Two of our services have their own login in that file. Their secrets are in `.env`:

- `gateway`: logs users in (`GATEWAY_CLIENT_SECRET`)
- `post-service`: reads users in background work, when nobody is logged in (`POST_SERVICE_CLIENT_SECRET`)

This setup has no HTTPS and runs in development mode. Do not put it on the internet.
