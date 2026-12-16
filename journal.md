## TP 07

### Étapes 4 et 5 — Durée et cache Maven

| Run     | Heure | Durée | Lien du run | Cache Maven | Raison
| ------- | ----- | ----- | ----------- |
| prévu   | 11:10 | 2m30s | —           |
| 1er run | 11:16 |  21s  | https://github.com/Aline-IRA/demo-cicd-blanchouin/actions/runs/49516578031 | maven cache is not found | le 1er run télécharge les dépendances Maven et sauvegarde le cache
| 2e run  | 11:17 |  17s  | https://github.com/Aline-IRA/demo-cicd-blanchouin/actions/runs/49516578031 | Cache restored successfully | 2e run les restaure directement sans retélécharger


Ca va pas compiler car on était sous java 21 et on passe à java25 avec le compilateur, mais on n'a rien changer dans le pox.xml donc il va aller chercher des ressources non adapter. 

Failed to execute goal org.apache.maven.plugins:maven-compiler-plugin:3.15.0:compile (default-compile) on project demo-cicd: Fatal error compiling: error: release version 25 not supported -> [Help 1]

Je pense que ça pas va marcher mais comme il ne trouvera pas, il passera a autre chose avec une erreur car comportement anormal. 
Donc la couleur sera rouge et il n'y aura ps d'artéfact. 

Message d'alerte:
build (25)
No files were found with the provided path: dossier-nan/*.jar. No artifacts will be uploaded.
Ceci est un test de fin de TP

Ce qui casse en premier:

la publication de l'artefact va échouer (à cause d'un conflit de nom d'artifact )
