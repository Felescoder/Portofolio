# Portofolio Muhammad Akbar Hafiz Zain

Website portofolio pribadi untuk Software Engineer / Backend & Full-Stack Architect.

## Struktur Proyek

```
.
├── backend/           # Laravel API Backend
│   ├── app/
│   ├── config/
│   └── ...
├── frontend/          # Vue 3 Frontend (admin & dynamic)
│   ├── src/
│   └── ...
├── frontend/static-view/  # Standalone static portfolio (no API required)
│   ├── dist/           # Build output - ready for deployment
│   └── ...
└── database/
    └── backup_feleston.sql  # Database dump (content + structure)
```

## Deployment

### Frontend (feleston.my.id)

Hasil build statis ada di `frontend/static-view/dist/`. File penting:
- `index.html` - entry point
- `assets/*.css`, `assets/*.js` - styling & scripts
- `assets/*.webp`, `assets/*.jpeg` - gambar proyek

#### Vercel Deployment

1. Fork / clone repository ke GitHub
2. Di Vercel Dashboard:
   - New Project → Import GitHub repository
   - Build Settings:
     - **Framework Preset**: `Other`
     - **Build Command**: `npm run build --prefix frontend/static-view` (atau jalankan manual dulu)
   - Output Directory: `frontend/static-view/dist`

#### Cloudflare Pages Deployment

1. Di Cloudflare Dashboard → Pages → Create a Site
2. Connect ke repository Anda
3. Build Settings:
   - **Build command**: `npm run build --prefix frontend/static-view`
   - **Build directory**: `frontend/static-view/dist`

### DNS Configuration

Agar `feleston.my.id` mengarah ke hasil deploy:

| Type | Name | Content |
|------|------|---------|
| CNAME | `@` | `cname.vercel-dns.com` (Vercel) |
| CNAME | `@` | `scw.pages.dev` (Cloudflare Pages) |

---

## Database

- `database/backup_feleston.sql` - dump MySQL lengkap (struktur + data)
- Backend membutuhkan PHP 8.3 + MySQL
- Konfigurasi `.env` ada di `backend/.env.example`


## Catatan

- `frontend/src/` adalah frontend dengan admin panel (membutuhkan Laravel API)
- `frontend/static-view/` adalah versi statis tanpa backend
- `backend/` tidak perlu untuk deployment statis