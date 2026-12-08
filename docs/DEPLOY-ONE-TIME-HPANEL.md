# One-time Hostinger (hPanel) — sblocca GitHub Actions

Fatto da questo Mac / agent:

- Chiave deploy generata: `~/.ssh/curaxe_deploy` (privata solo locale + secret GitHub)
- Secret già su **curaxedev/curaxe**: `DEPLOY_SSH_HOST/USER/PORT/KEY`, `DEPLOY_API_PATH`, `DEPLOY_WEB_PATH`
- Valori usati (dalle sessioni prod precedenti):
  - Host `82.198.227.195`, user `u641205820`, porta `65002`
  - API `/home/u641205820/curaxe/federicoandreoli-api`
  - Web `/home/u641205820/domains/curaxe.it/public_html`

## Cosa manca (solo tu, 2 minuti su hPanel)

### 1. Backup DB

hPanel → Databases → backup/export MySQL produzione.

### 2. Incolla questa chiave pubblica in SSH Keys

hPanel → Advanced → SSH Access → Add SSH key (o authorized keys):

```
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIK8sPe9vXTfx2QH8I10+IVKNaPolPrDYHwx4ni27VIzH curaxe-github-deploy
```

Fingerprint: `SHA256:fHtYApoPp9lsAPgEwtE/LF6Rvenr4DK38VXhCBgrFJY`

### 3. PHP ≥ 8.4

hPanel → PHP configuration per `api.curaxe.it` → **8.4+**.

### 4. (Consigliato) Environment `production` su GitHub

Serve un account **Admin** su `curaxedev/curaxe`:

1. Settings → Environments → New → `production`
2. Required reviewers: te stesso
3. I workflow Deploy già referenziano `environment: production`

### 5. Dopo i punti 1–2

Da GitHub → Actions → **Deploy Web** → Run workflow → (approva se richiesto) → poi **Deploy API**.

Oppure dimmelo in chat e rilancio io i `workflow_dispatch`.

## Kill switch

- GitHub: elimina secret `DEPLOY_SSH_KEY`
- hPanel: rimuovi la chiave `curaxe-github-deploy`
