## TP 07

### Étapes 4 et 5 — Durée et cache Maven

| Run     | Heure | Durée | Lien du run | Cache Maven | Raison
| ------- | ----- | ----- | ----------- |
| prévu   | 11:10 | 2m30s | —           |
| 1er run | 11:16 |  21s  | https://github.com/Aline-IRA/demo-cicd-blanchouin/actions/runs/49516578031 | maven cache is not found | le 1er run télécharge les dépendances Maven et sauvegarde le cache
| 2e run  | 11:17 |  17s  | https://github.com/Aline-IRA/demo-cicd-blanchouin/actions/runs/49516578031 | Cache restored successfully | 2e run les restaure directement sans retélécharger


Ca va pas compiler car on était sous java 21 et on passe à java25 avec le compilateur, mais on n'a rien changer dans le pox.xml donc il va aller chercher des ressources non adapter. 