# Production deployment

Combine `compose.yml` with `compose.production.yml` and a private env file based on `deployment/production.env.example`.

## Prepare secrets

1. Create a private environment file outside the repository. Replace every `REPLACE_WITH...` value with a distinct random value and set `CORS_ORIGINS` to the exact HTTPS frontend origins. Do not leave the example file values in place.
2. Generate a fresh Identity RSA signing key pair for this deployment. Do not reuse the tracked local keys. Keep the private key mounted only into Identity and publish the matching public key through JWKS.
3. Create `secrets/social-media-db-password` with a unique database password. Keep it out of version control. `IDENTITY_DB_PASSWORD` and `BUSINESS_DB_PASSWORD` are applied on first initialization of a new MySQL volume. Existing volumes retain their grants; change those passwords in MySQL and the environment file together during a planned rotation.
4. Configure SMTP and WhatsApp OTP delivery before opening registration to users. Add social publishing credentials only for providers that are enabled.

## Build and launch

Install Java 21 and Maven, then run `mvn verify` from this repository root. Build the sibling frontend in `../AV-frontend` with `npm ci` and `npm run build`; its `.env.production` sets the public API URL. Deploy `../AV-frontend/dist/` to the HTTPS website origin and configure the web server to route unknown paths to `index.html`.

Validate and start the backend with the private env file:

```sh
docker compose -f compose.yml -f compose.production.yml --env-file /secure/path/av-production.env config --quiet
docker compose -f compose.yml -f compose.production.yml --env-file /secure/path/av-production.env up -d --build
```

Put an HTTPS reverse proxy in front of the loopback-only gateway at `127.0.0.1:8080`. Keep MySQL and internal services private. Back up the database and signing keys, then verify `/actuator/health` and the public API from the deployed origins.

The environment file, social database password file, and RSA keys must stay outside source control. If a real credential or signing key has ever been pushed to a remote repository, rotate it and remove it from the remote Git history before deployment.
