# Patch Lantern Studio

A static Astro landing page for the studio. The email link opens the visitor’s mail app. The fonts and illustrations are served locally.

## Development

Use Node 24 and npm. Run `npm ci`, then `npm run dev`. Use `npm run build` to generate `dist/` and `npm run preview` to review it locally.

Edit the copy and email address in `src/pages/index.astro`. The vector lantern, browser icons, Apple touch icon, Devon illustration and 1200 × 630 sharing card live in `public/`.

## Self-hosting with Portainer and Caddy

The builder runs once. It builds Astro inside the image and copies the static output into a dedicated host directory on startup. No web server runs in this stack.

1. On the Docker host, use a separate Portainer Git stack for this repository. Track `refs/heads/main` and select `docker-compose.yml`. Keep the existing Git update trigger and ensure it rebuilds the image and recreates the builder on changes. Deploy the stack. An exit code of 0 with “Patch Lantern Studio published” is expected.
2. In the existing Caddy service, add this entry under its current `volumes` list, preserving the other mounts. Both stacks must use the same Docker host.

   ```yaml
   - /root/patch-lantern:/srv/patch-lantern:ro
   ```

3. Append the two site blocks from [Caddyfile.example](Caddyfile.example) to your existing Caddyfile. Redeploy the Caddy service once to apply the mount and configuration. Later site builds only update the shared files.
4. Point both apex domains at your public Caddy endpoint. Check both IPv4 and any advertised IPv6 records. With HTTPS active, verify the .com homepage returns 200 and the UK domain redirects to the same path and query on .com.

   ```sh
   curl -I https://patchlanternstudio.com/
   curl -I 'https://patchlanternstudio.co.uk/lantern.svg?test=1'
   ```

The publish step overwrites matching files and leaves older assets in place. Remove obsolete files manually from the dedicated directory if necessary. To roll back, revert the site commit and redeploy.
