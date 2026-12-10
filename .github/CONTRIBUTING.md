# Règles de contribution

Merci de contribuer à **restoreTools**. Le dépôt décrit des outils destinés à traiter des sauvegardes Android, potentiellement très sensibles. La protection des données doit primer sur la commodité.

## État du projet

Les commandes `extract`, `callog2xml` et `mmssms2xml` sont décrites dans le README, mais ne sont pas encore implémentées dans le dépôt. Les commandes et formats indiqués sont des interfaces prévues, pas des fonctionnalités à considérer comme opérationnelles. Veuillez le préciser dans toute proposition qui touche à ces outils.

## Proposer une modification

1. Ouvrez une issue pour discuter d’un changement important avant de commencer.
2. Faites une branche dédiée et gardez les modifications ciblées.
3. Ajoutez ou mettez à jour la documentation et les tests quand cela s’applique.
4. Lancez les vérifications disponibles localement. Les workflows de dépôt vérifient actuellement la structure et les règles de confidentialité ; ils ne valident pas encore des convertisseurs fonctionnels.
5. Ouvrez une pull request en expliquant le problème, la solution, les limites et les vérifications effectuées.

## Données et sécurité

- N’ajoutez jamais de vraies sauvegardes, bases de données, contacts, messages, numéros de téléphone, pièces jointes, XML issus de données réelles ou secrets.
- Les exemples et fixtures de test doivent être synthétiques, documentés et non ré-identifiants.
- N’incluez pas de données personnelles dans une issue ou une pull request, même pour illustrer un bug. Décrivez le cas avec des valeurs fictives.
- Pour signaler une vulnérabilité, suivez `SECURITY.md` au lieu de créer une issue publique.

## Style

- Rédigez la documentation destinée aux utilisateurs en français, sauf raison particulière.
- Documentez clairement les formats d’entrée/sortie, les hypothèses, les erreurs et les effets sur les fichiers.
- Préservez les sources d’origine : les outils ne devraient pas modifier une sauvegarde ou une base en place.
- N’affirmez pas qu’un outil est testé ou pris en charge sans vérification reproductible.

En contribuant, vous acceptez que vos contributions soient examinées et publiées sous les conditions applicables au dépôt. Aucune licence de contribution distincte n’est créée par ce document.
