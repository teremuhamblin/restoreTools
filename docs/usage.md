# Guide d’utilisation

> **État actuel :** ce dépôt contient actuellement de la documentation et une structure de projet. Les outils `extract`, `callog2xml` et `mmssms2xml` ne sont pas implémentés. Les commandes ci-dessous sont des exemples de conception, pas des commandes fonctionnelles.

## Parcours prévu

1. Travailler uniquement sur une sauvegarde que vous êtes autorisé à consulter.
2. Conserver une copie intacte de l’image et des bases de données d’origine.
3. Après implémentation des outils, vérifier leur sortie avant de la transférer sur un appareil.
4. Ne jamais publier les sauvegardes, bases de données ou fichiers XML : ils peuvent contenir des données personnelles.

## Interfaces envisagées

```text
extract <image_sauvegarde>
callog2xml contacts2.db
mmssms2xml mmssms.db
```

Les formats d’image, options, codes de sortie, schémas de base de données et chemins des fichiers générés restent à définir. N’exécutez pas ces exemples en attendant que les programmes correspondants soient ajoutés.
