# One-time Hostinger (hPanel) — sblocca GitHub Actions

Secrets e Actions vivono su **`BackSoftwareJR/bk-curaxe`** (account collegato).  
`curaxedev/curaxe` è solo mirror.

Valori produzione:

- Host `88.223.93.48`, user `u641205820`, porta `65002`
- API `/home/u641205820/curaxe/federicoandreoli-api`
- Web `/home/u641205820/domains/curaxe.it/public_html`

## Checklist

1. Backup DB su hPanel.
2. Pubkey `~/.ssh/curaxe_github_actions_deploy.pub` in hPanel → SSH Keys.
3. Secret `DEPLOY_SSH_*` + path su **BackSoftwareJR/bk-curaxe**.
4. PHP ≥ 8.4 su `api.curaxe.it`.
5. Primo deploy: Actions su bk-curaxe → Deploy Web, poi Deploy API.

Kill switch: elimina `DEPLOY_SSH_KEY` su bk-curaxe o la pubkey su Hostinger.
