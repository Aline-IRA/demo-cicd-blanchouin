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

## TP 8
### Etape 1 - Lire les tests existants
Cette fonction parse_reads_the_three_numbers :
- Arrange/Act : Version version = Version.parse("1.4.2");
- Assert : les trois assertEquals vérifient major(), minor() et patch()

Cette fonction next_minor_resets_the_patch :
- Arrange : Version.parse("1.4.2")
- Act : .nextMinor()
- Assert : assertEquals("1.5.0", next.toString());

Cette fonction compare_is_numeric :
- Arrange : les deux versions "1.10.0" et "1.9.0"
- Act : .compareTo(...)
- Assert : assertTrue(... > 0)

Cette fonction parse_rejects_garbage :
- Arrange / Act / Assert regroupés : assertThrows exécute Version.parse("1.4") et vérifie qu'une IllegalArgumentException est levée.

### Etape 3 - Le seuil de couverture
Prédiction: Le build passera mais il n'appelera pas les deux tests que l'on viens d'écrire. verify_zero_major_minor_and_patch, compare_versionning
Résultat: [WARNING] Rule violated for class org.sebsy.cicd.Version: instructions covered ratio is 0.75, but expected minimum is 0.80 
Comme on n'appel pas tout les tests, le taux de couverture est insatisfansant, donc rien ne passe car notre condition des 80% de couverture n'est pas respecter. 

en effet la fonction nextPatch() n'est pas couvert. 

Diagnostic: 
[ERROR] High: Comparison of String parameter using == or != in org.sebsy.cicd.Version.sameVersion(String, String) [org.sebsy.cicd.Version] At Version.java:[line 66] ES_COMPARING_PARAMETER_STRING_WITH_EQ
La règle reproche au code d'utiliser une comparaison 'risqué'. 

Conclusion:
Log: [WARNING] Rule violated for class org.sebsy.cicd.Version: instructions covered ratio is 0.72, but expected minimum is 0.80
Text zone de fusion:
Merging is blocked due to pending merge requirements

## Bonus
« Qu'est-ce que jacoco:check devrait connaître pour faire la même mesure ?»
- jacoco:check ne regarde que l'état actuel du bytecode et du rapport de couverture : il ignore l'historique Git.
- Pour mesurer uniquement le code nouveau, il devrait connaître le diff Git (la branche/commit de référence, comme main, et les lignes exactement ajoutées ou modifiées depuis cette base), afin de croiser ces lignes avec celles couvertes dans son rapport.

## TP09
### Etape 4
=> [build 1/6] FROM docker.io/library/maven:3.9-eclipse-temurin-25@  0.0s
 => CACHED [build 2/6] WORKDIR /app                                   0.0s
 => CACHED [build 3/6] COPY pom.xml .                                 0.0s
 => CACHED [build 4/6] RUN mvn -B dependency:go-offline               0.0s
 => CACHED [build 5/6] COPY src ./src                                 0.0s
 => CACHED [build 6/6] RUN mvn -B clean package -DskipTests           0.0s

 Prediction: Dans ce cas, ce ne sera pas Cached mais autre chose car on aura modifier le fichier ? 

  => [build 1/6] FROM docker.io/library/maven:3.9-eclipse-temurin-25@  0.1s
 => => resolve docker.io/library/maven:3.9-eclipse-temurin-25@sha256  0.1s
 => [internal] load build context                                     0.0s
 => => transferring context: 7.83kB                                   0.0s
 => [stage-1 1/3] FROM docker.io/library/eclipse-temurin:25-jre-nobl  0.1s
 => => resolve docker.io/library/eclipse-temurin:25-jre-noble@sha256  0.1s
 => CACHED [build 2/6] WORKDIR /app                                   0.0s
 => [build 3/6] COPY pom.xml .                                        0.1s
 => [build 4/6] RUN mvn -B dependency:go-offline                     62.0s
 => [build 5/6] COPY src ./src                                        0.1s
 => [build 6/6] RUN mvn -B clean package -DskipTests                  8.1s
 => CACHED [stage-1 2/3] WORKDIR /app                                 0.0s


Je pense qu'il y aura des couches CACHED en touchant à App.java