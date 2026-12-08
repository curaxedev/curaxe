# Deploy sicuro Curaxe: GitHub Actions + SSH

## TL;DR

| Domanda | Risposta |
|---------|----------|
| Repo sorgente | **[curaxedev/curaxe](https://github.com/curaxedev/curaxe)** (`origin`) |
| Mirror | `BackSoftwareJR/bk-curaxe` (opzionale, remote `bk`) |
| Password Hostinger in GitHub? | **Mai** |
| Stripe / Resend / DB | Solo `.env` **sul server** |
| Come pubblica | Actions → SSH con chiave deploy ed25519 |
| SSH dal Mac per publish? | **No** (solo setup one-time su hPanel) |

```text
push/merge su main (curaxedev/curaxe)
  → CI (test + build)
  → Environment "production" (approval umana su GitHub)
  → Actions SSH → Hostinger (git pull / rsync + migrate)
```

Kill switch: cancella secret `DEPLOY_SSH_KEY` o togli la pubkey da Hostinger SSH Keys.

---

## Setup one-time (hPanel + GitHub)

### 1. Backup DB

hPanel → Databases → export / backup MySQL produzione.

### 2. Chiave deploy

Sul Mac (una volta, solo per creare i secret — non per pubblicare):

```bash
ssh-keygen -t ed25519 -C "curaxe-github-deploy" -f ~/.ssh/curaxe_deploy -N ""
```

- `~/.ssh/curaxe_deploy` → secret GitHub `DEPLOY_SSH_KEY` (intero file, BEGIN/END)
- `~/.ssh/curaxe_deploy.pub` → hPanel → Advanced → SSH Access / SSH Keys (incolla la pubblica)

### 3. Secret su `curaxedev/curaxe`

Settings → Secrets and variables → Actions (serve permesso **Admin** sull’org/repo):

| Secret | Contenuto |
|--------|-----------|
| `DEPLOY_SSH_HOST` | hostname/IP SSH Hostinger |
| `DEPLOY_SSH_USER` | utente SSH |
| `DEPLOY_SSH_PORT` | porta SSH (spesso `65002`) |
| `DEPLOY_SSH_KEY` | chiave privata deploy |
| `DEPLOY_API_PATH` | path assoluto API, es. `/home/u…/curaxe/federicoandreoli-api` |
| `DEPLOY_WEB_PATH` | docroot SPA, es. `/home/u…/domains/curaxe.it/public_html` |

### 4. Environment `production`

Settings → Environments → `production` → Required reviewers (tu).  
I workflow Deploy API / Deploy Web usano questo environment: ogni publish chiede conferma su GitHub.

### 5. PHP Hostinger

Serve **PHP ≥ 8.4.1** (allineato a Composer lock + CI).

---

## Cosa NON mettere mai su GitHub

- `APP_KEY`, `DB_PASSWORD`, `STRIPE_SECRET`, `RESEND_API_KEY`, Turnstile secret
- Password pannello Hostinger / FTP
- Dump DB, `.env` di produzione

---

## Flusso quotidiano

1. Lavoro / Cloud Agent su `curaxedev/curaxe`.
2. Merge/push su `main`.
3. CI verde.
4. Approvi Environment `production` su GitHub.
5. Actions pubblica Web (build + rsync) e/o API (`git pull` monorepo + composer + migrate + cache).

Primo go-live consigliato: Actions → **Run workflow** (`workflow_dispatch`) Web, poi API.

### Spegnere il deploy

- GitHub: elimina `DEPLOY_SSH_KEY` o disabilita i workflow
- Hostinger: rimuovi la chiave `curaxe-github-deploy` da SSH Keys

---

## Checklist

- [ ] Backup DB fatto
- [ ] Pubkey deploy in hPanel
- [ ] Secret + Environment `production` su `curaxedev/curaxe`
- [ ] PHP ≥ 8.4 su Hostinger
- [ ] Server monorepo in `~/curaxe` con `origin` → `https://github.com/curaxedev/curaxe.git` (il job API lo riallinea se diverso)
- [ ] Smoke: `https://api.curaxe.it/up`, `https://curaxe.it`

Guide: [GO-LIVE-SSH.md](GO-LIVE-SSH.md), [DEPLOY-HOSTINGER.md](../federicoandreoli-api/docs/DEPLOY-HOSTINGER.md).
