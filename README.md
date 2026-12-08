# Federico-Ad / Curaxe (monorepo)

Piattaforma: SPA React + API Laravel.

| Cartella | Produzione |
|----------|------------|
| [federicoandreoli-web](federicoandreoli-web/) | `https://curaxe.it` |
| [federicoandreoli-api](federicoandreoli-api/) | `https://api.curaxe.it` |

## Deploy sicuro

- Repo primario (sorgente di verità + Actions): **[curaxedev/curaxe](https://github.com/curaxedev/curaxe)**
- Mirror opzionale: [BackSoftwareJR/bk-curaxe](https://github.com/BackSoftwareJR/bk-curaxe)

Flusso: **push/merge su `main` → CI → approval Environment `production` → GitHub Actions SSH → Hostinger**.  
Niente deploy quotidiano via SSH dal Mac: solo Actions usa la chiave deploy.

Guide:

- [docs/GITHUB-DEPLOY-SECURE.md](docs/GITHUB-DEPLOY-SECURE.md) — setup secret + flusso Actions
- [docs/GO-LIVE-SSH.md](docs/GO-LIVE-SSH.md) — bootstrap Hostinger (una tantum)
- [DEPLOY-HOSTINGER.md](federicoandreoli-api/docs/DEPLOY-HOSTINGER.md)
- [CLOUDFLARE-SETUP.md](federicoandreoli-api/docs/CLOUDFLARE-SETUP.md)
- [RESEND-SETUP.md](federicoandreoli-api/docs/RESEND-SETUP.md)
- [SECURITY-INTEGRATIONS.md](federicoandreoli-api/docs/SECURITY-INTEGRATIONS.md)

## Principio sicurezza

- **GitHub Secrets** = solo accesso deploy (SSH key dedicata + host/porta/path).
- **Server `.env`** = Stripe, Resend, DB, Turnstile.
- Mai password pannello Hostinger in CI.
- Migrate aggiorna lo schema; non cancella i dati. Backup DB da hPanel prima del primo deploy automatico.
