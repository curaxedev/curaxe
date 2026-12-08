# Federico-Ad / Curaxe (monorepo)

Piattaforma: SPA React + API Laravel.

| Cartella | Produzione |
|----------|------------|
| [federicoandreoli-web](federicoandreoli-web/) | `https://curaxe.it` |
| [federicoandreoli-api](federicoandreoli-api/) | `https://api.curaxe.it` |

## Deploy sicuro

- Repo primario (sorgente + Actions + secrets): **[BackSoftwareJR/bk-curaxe](https://github.com/BackSoftwareJR/bk-curaxe)**
- Mirror org: [curaxedev/curaxe](https://github.com/curaxedev/curaxe) (solo copia, tenere allineato)

Flusso: **push/merge su `main` di bk-curaxe → CI → GitHub Actions SSH → Hostinger**.  
Niente deploy quotidiano via SSH dal Mac: solo Actions usa la chiave deploy.

Guide:

- [docs/GITHUB-DEPLOY-SECURE.md](docs/GITHUB-DEPLOY-SECURE.md) — setup secret + flusso Actions
- [docs/GO-LIVE-SSH.md](docs/GO-LIVE-SSH.md) — bootstrap Hostinger (una tantum)
- [docs/DEPLOY-ONE-TIME-HPANEL.md](docs/DEPLOY-ONE-TIME-HPANEL.md)
- [DEPLOY-HOSTINGER.md](federicoandreoli-api/docs/DEPLOY-HOSTINGER.md)
- [CLOUDFLARE-SETUP.md](federicoandreoli-api/docs/CLOUDFLARE-SETUP.md)
- [RESEND-SETUP.md](federicoandreoli-api/docs/RESEND-SETUP.md)
- [SECURITY-INTEGRATIONS.md](federicoandreoli-api/docs/SECURITY-INTEGRATIONS.md)

## Principio sicurezza

- **GitHub Secrets** (su `BackSoftwareJR/bk-curaxe`) = solo accesso deploy (SSH key + host/porta/path).
- **Server `.env`** = Stripe, Resend, DB, Turnstile.
- Mai password pannello Hostinger in CI.
- Migrate aggiorna lo schema; non cancella i dati.
