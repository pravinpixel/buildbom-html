# BuildBOM – customer portal mock screens (static site)

Four linked screens, converted from the design into plain HTML.
No build step, no server code, no database: upload the files as they are.

| File | Screen |
|---|---|
| index.html | Home page |
| build-bom.html | Build a BOM (products, quantities, units, delivery details) |
| red-bricks.html | Category page: Red clay bricks |
| how-it-works.html | How it works (flow chart) |
| favicon.svg | Browser tab icon |

The screens link to each other (Start a BOM, BOM cart, Bricks & Blocks, How it works, logo → home).
Buttons such as "Add to BOM" or "Send BOM to suppliers" are visual only.
Fonts (Montserrat, Inter) load from Google Fonts, so the server needs no font files.

## Deploy options

**Any web server / cPanel / shared hosting**
Upload index.html, build-bom.html, red-bricks.html, how-it-works.html and favicon.svg to the web root (e.g. public_html).

**Nginx on a VM (AWS EC2, Azure VM, GCP Compute, DigitalOcean)**
1. Copy the files to /usr/share/nginx/html (or your site root).
2. Use deploy/nginx.conf as the site config, then `sudo nginx -t && sudo systemctl reload nginx`.
3. Add HTTPS with Let's Encrypt: `sudo certbot --nginx -d your-domain`.

**Docker (any cloud that runs containers)**
```
docker build -t buildbom-mock .
docker run -d -p 80:80 buildbom-mock
```

**Static hosting / object storage**
- AWS S3 + CloudFront, Azure Static Web Apps, Google Cloud Storage, Netlify, Vercel, Cloudflare Pages:
  upload the folder and set index.html as the index document.
- Example (AWS CLI): `aws s3 sync . s3://YOUR-BUCKET --exclude "deploy/*" --exclude "Dockerfile" --exclude "README.md"`

## Before showing it publicly
- "BuildBOM" is a working name; supplier names, ratings, counts and delivery days are sample data.
- Replace placeholders: [support number], support@[domain].in, [QR], [Project name], brand tiles.
- Store buttons are plain designs; use the official Google Play / App Store badges on a live site.
"# buildbom-html" 
