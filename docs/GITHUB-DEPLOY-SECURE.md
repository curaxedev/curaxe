# Deploy sicuro Curaxe: GitHub Actions + SSH

## TL;DR

| Domanda | Risposta |
|---------|----------|
| Repo sorgente | **[BackSoftwareJR/bk-curaxe](https://github.com/BackSoftwareJR/bk-curaxe)** (`origin`) |
| Mirror | `curaxedev/curaxe` (remote `curaxedev`) — solo copia, tenere allineato |
| Password Hostinger in GitHub? | **Mai** |
| Stripe / Resend / DB | Solo `.env` **sul server** |
| Come pubblica | Actions su **bk-curaxe** → SSH con chiave deploy ed25519 |
| SSH dal Mac per publish? | **No** (solo setup one-time su hPanel) |

```text
push/merge su main (BackSoftwareJR/bk-curaxe)
  → mirror push su curaxedev/curaxe (obbligatorio: l’API sul server tira da lì)
  → Actions su bk-curaxe (secret + CI)
  → SSH Hostinger: Web = build+rsync da Actions; API = git pull dal mirror pubblico + migrate
```

Nota: `bk-curaxe` è **privato**, quindi il server non può clonarlo in HTTPS senza deploy key. Per questo il `git pull` API usa il mirror pubblico `curaxedev/curaxe`. Secrets e workflow partono comunque da **bk**.

Kill switch: cancella secret `DEPLOY_SSH_KEY` su bk-curaxe o togli la pubkey da Hostinger SSH Keys.

---

## Setup one-time (hPanel + GitHub)

### 1. Backup DB

hPanel → Databases → export / backup MySQL produzione.

### 2. Chiave deploy

```bash
ssh-keygen -t ed25519 -a 100 -C "curaxe-github-actions-deploy" \
  -f ~/.ssh/curaxe_github_actions_deploy -N ""
```

- privata → secret GitHub `DEPLOY_SSH_KEY` su **bk-curaxe**
- pubblica → hPanel → SSH Keys

### 3. Secret su `BackSoftwareJR/bk-curaxe`

| Secret | Contenuto |
|--------|-----------|
| `DEPLOY_SSH_HOST` | `88.223.93.48` |
| `DEPLOY_SSH_USER` | `u641205820` |
| `DEPLOY_SSH_PORT` | `65002` |
| `DEPLOY_SSH_KEY` | chiave privata deploy |
| `DEPLOY_API_PATH` | `/home/u641205820/curaxe/federicoandreoli-api` |
| `DEPLOY_WEB_PATH` | `/home/u641205820/domains/curaxe.it/public_html` |

### 4. PHP Hostinger

Serve **PHP ≥ 8.4.1**.

---

## Flusso quotidiano

1. Lavoro / agent su **`BackSoftwareJR/bk-curaxe`**.
2. Merge/push su `main`.
3. Actions pubblica Web e/o API.
4. Allinea il mirror: `git push curaxedev main`.

### Spegnere il deploy

- GitHub (bk-curaxe): elimina `DEPLOY_SSH_KEY`
- Hostinger: rimuovi la chiave `curaxe-github-actions-deploy`

Guide: [GO-LIVE-SSH.md](GO-LIVE-SSH.md), [DEPLOY-ONE-TIME-HPANEL.md](DEPLOY-ONE-TIME-HPANEL.md).
