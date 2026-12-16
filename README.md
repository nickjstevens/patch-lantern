# Patch Lantern Studio

A static Astro landing page for the studio. The email link opens the visitor’s mail app. The fonts and illustrations are served locally.

## Development

Use Node 24 and npm. Run `npm ci`, then `npm run dev`. Use `npm run build` to generate `dist/` and `npm run preview` to review it locally.

Edit the copy and email address in `src/pages/index.astro`. The vector lantern, browser icons, Apple touch icon, Devon illustration and 1200 × 630 sharing card live in `public/`.

## Hosting

The canonical URL is https://patchlanternstudio.com/. On Vercel, import this repository as an Astro project and attach both apex domains to the same production deployment. Set the DNS records according to the host’s instructions and verify HTTPS on both domains. The host condition in `vercel.json` redirects patchlanternstudio.co.uk to patchlanternstudio.com, preserving paths. Other static hosts need an equivalent permanent redirect.

After deployment check that the .com homepage returns 200 and that the .co.uk homepage redirects directly to it.
