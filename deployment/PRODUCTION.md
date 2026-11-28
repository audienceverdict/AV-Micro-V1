# Production deployment

The checked-in Compose file is for local development. For a production-shaped stack, combine it with `compose.production.yml` and a private env file based on `production.env.example`.

## Prepare secrets

1. Create a private environment file outside the repository. Set every required secret and the exact HTTPS origins serving the frontend.
2. Generate a fresh Identity RSA signing key pair for this deployment. Do not reuse the tracked local keys. Keep the private key mounted only into Identity and publish the matching public key through JWKS.
3. Create `secrets/social-media-db-password` with a unique database password. Keep it out of version control.
4. Configure SMTP and WhatsApp OTP delivery before opening registration to users. Add social publishing credentials only for providers that are enabled.

## Build and launch

Run `mvn verify` from the repository root, then run `npm ci` and `npm run build` in `AV-frontend`. The frontend build uses the production API URL from `.env.production`; deploy the resulting `dist/` files to the HTTPS website origin and configure the web server to route unknown paths to `index.html`.

Validate and start the backend with the private env file:

```sh
docker compose -f compose.yml -f compose.production.yml --env-file /secure/path/av-production.env config --quiet
docker compose -f compose.yml -f compose.production.yml --env-file /secure/path/av-production.env up -d --build
```

Put an HTTPS reverse proxy in front of the loopback-only gateway at `127.0.0.1:8080`. Keep MySQL and internal services private. Back up the database and signing keys, then verify `/actuator/health` and the public API from the deployed origins.

The environment file, social database password file, and RSA keys must stay outside source control. If a real credential or signing key has ever been pushed to a remote repository, rotate it and remove it from the remote Git history before deployment.
