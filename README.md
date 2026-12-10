<div align="center">

# restoreTools

### Récupérez et convertissez des données Android à partir de sauvegardes

**Projet de boîte à outils en ligne de commande visant à extraire des bases de données Android et à les convertir en fichiers XML compatibles avec des applications de restauration.**

![Version](https://img.shields.io/badge/version-1.7-2563EB?style=for-the-badge)
![Statut](https://img.shields.io/badge/statut-stable-15803D?style=for-the-badge)
![Plateforme](https://img.shields.io/badge/plateforme-Android-166534?style=for-the-badge)

[Présentation](#présentation) · [État de la version](#état-de-la-version-17) · [Fonctionnalités prévues](#fonctionnalités-prévues) · [Outils prévus](#outils-prévus) · [Guide](#guide-dutilisation) · [Confidentialité](#confidentialité-et-bonnes-pratiques) · [Structure](#structure-du-projet) · [Licence](#licence)

</div>

---

## Sommaire

- [Présentation](#présentation)
- [État de la version 1.7](#état-de-la-version-17)
- [Fonctionnalités prévues](#fonctionnalités-prévues)
- [Outils prévus](#outils-prévus)
- [Prérequis](#prérequis)
- [Guide d’utilisation](#guide-dutilisation)
- [Confidentialité et bonnes pratiques](#confidentialité-et-bonnes-pratiques)
- [Documentation](#documentation)
- [Structure du projet](#structure-du-projet)
- [Contribution et sécurité](#contribution-et-sécurité)
- [Licence](#licence)

## Présentation

**restoreTools** est un projet de récupération et de conversion de données Android. L’objectif est de proposer des utilitaires permettant de rechercher ou d’extraire des bases de données depuis des sauvegardes, puis de produire des fichiers XML utilisables avec des applications de restauration.

## État de la version 1.7

> [!IMPORTANT]
> La version 1.7 fournit actuellement la documentation et l’ossature du projet. Les programmes `extract`, `callog2xml` et `mmssms2xml` ne sont pas implémentés dans ce dépôt : les exemples de commandes ci-dessous sont des interfaces envisagées, pas des commandes fonctionnelles. Aucune extraction, conversion ou restauration ne peut être effectuée avec l’état actuel du dépôt.

Les changements documentaires de cette version sont consignés dans [`CHANGELOG.md`](CHANGELOG.md). Les répertoires de code, d’échantillons et de tests contiennent des fichiers README de repérage ; ils ne contiennent pas encore les exécutables, implémentations ni bases de démonstration décrits comme objectifs.

## Fonctionnalités prévues

- 🧩 Analyser des images de systèmes de fichiers **YAFFS**, notamment des sauvegardes de recovery.
- 🔎 Rechercher les bases de données Android de contacts et de SMS/MMS dans une image brute.
- ☎️ Convertir `contacts2.db` en XML de journal d’appels compatible avec l’application cible.
- 💬 Convertir `mmssms.db` en XML de messages SMS/MMS compatible avec l’application cible.

Ces fonctions restent des objectifs tant que leurs implémentations, formats pris en charge et tests ne sont pas présents.

## Outils prévus

| Commande envisagée | Entrée envisagée | Résultat envisagé | Application de restauration mentionnée |
|:--|:--|:--|:--|
| `extract` | Image YAFFS ou image brute | Recherche/extraction des bases `contacts2.db` et `mmssms.db` | — |
| `callog2xml` | `contacts2.db` | XML de journal d’appels | [Call Logs Backup & Restore](http://goo.gl/MOKKJ) |
| `mmssms2xml` | `mmssms.db` | XML de messages | [SMS Backup & Restore](http://goo.gl/ZO5cy) |

Les noms, arguments, formats et chemins de sortie ne sont pas encore validés. Les liens vers des applications tierces sont fournis à titre informatif ; vérifiez leur disponibilité et leur compatibilité avant utilisation.

## Prérequis

Lorsque les outils seront implémentés, le parcours visé nécessitera :

- une sauvegarde de recovery ou les bases de données Android à convertir, utilisées avec autorisation ;
- un environnement compatible avec les outils ;
- un accès au stockage de l’appareil cible ;
- l’application de restauration correspondante, si elle est toujours disponible et compatible.

Ces prérequis ne signifient pas que les outils sont actuellement disponibles.

## Guide d’utilisation

Le parcours visé est : **image de sauvegarde → bases de données → fichiers XML → restauration sur l’appareil**.

Les exemples suivants décrivent l’interface envisagée uniquement. Ils ne fonctionneront pas avec le contenu actuel du dépôt.

### 1. Extraire les bases de données

```bash
extract <image_sauvegarde>
```

### 2. Convertir le journal d’appels

```bash
callog2xml contacts2.db
```

### 3. Convertir les SMS et MMS

```bash
mmssms2xml mmssms.db
```

Après l’implémentation, il faudra documenter les formats d’entrée et de sortie, les erreurs, les options et le chemin réel des fichiers générés. Consultez [`docs/usage.md`](docs/usage.md) et [`docs/formats-xml.md`](docs/formats-xml.md) pour connaître les limites documentées actuellement.

## Confidentialité et bonnes pratiques

Les sauvegardes Android, bases de données et fichiers XML peuvent contenir des données personnelles très sensibles.

- 🔒 Traitez ces fichiers comme confidentiels et ne les partagez pas publiquement.
- 🗂️ Conservez une copie intacte des fichiers d’origine et travaillez sur des copies.
- ✅ Ne traitez que des données auxquelles vous êtes autorisé à accéder.
- 🧪 Pour les exemples et tests publiés, utilisez uniquement des données synthétiques, sans information personnelle ni ré-identifiante.
- 🚫 Ne commitez jamais de sauvegarde réelle, base de données personnelle, export XML réel, identifiant ou secret.
- 🔍 Vérifiez la compatibilité du XML avec l’application cible avant toute restauration.

## Documentation

- [`CHANGELOG.md`](CHANGELOG.md) — changements documentés pour la version 1.7.
- [`docs/usage.md`](docs/usage.md) — parcours et interfaces envisagés, avec les limites actuelles.
- [`docs/formats-xml.md`](docs/formats-xml.md) — exigences à définir avant toute implémentation des convertisseurs.
- [`bin/README.md`](bin/README.md) — état des commandes prévues.
- [`samples/README.md`](samples/README.md) — règles concernant les échantillons synthétiques.
- [`tests/README.md`](tests/README.md) — état des tests et consignes de confidentialité.

## Structure du projet

```text
restoreTools/
├── README.md
├── LICENSE
├── CHANGELOG.md
├── bin/
│   └── README.md
├── docs/
│   ├── usage.md
│   └── formats-xml.md
├── samples/
│   └── README.md
├── src/
│   ├── README.md
│   ├── extract/README.md
│   ├── callog2xml/README.md
│   ├── mmssms2xml/README.md
│   └── common/README.md
└── tests/
    └── README.md
```

Cette arborescence reflète les fichiers présents dans le dépôt ; les répertoires réservés ne constituent pas des outils opérationnels.

## Contribution et sécurité

Avant de contribuer, vérifiez l’état réel du dépôt et n’incluez que des données synthétiques. Pour tout signalement, ne publiez ni sauvegarde, ni base réelle, ni export contenant des données personnelles.

Les fichiers de gouvernance et les workflows GitHub Actions envisagés n’ont pas été ajoutés au dépôt ; aucune politique de contribution ou automatisation CI n’est donc annoncée ici comme active. Pour les sujets de sécurité, utilisez les mécanismes privés de signalement proposés par GitHub s’ils sont activés pour ce dépôt, et ne publiez pas de détails exploitables dans une issue publique.

## Licence

Copyright (C) 2026 TheMadDoG.tmdg.

Le fichier [`LICENSE`](LICENSE) précise qu’aucune licence open source n’a été fournie et que tous droits sont réservés par défaut. Consultez-le avant toute réutilisation ou redistribution.

**restoreTools pour Android · version 1.7 · stable**
