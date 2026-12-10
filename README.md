# restoreTools
* **v1.7 Stable**

<div align="center">

### Récupérez et convertissez des données Android à partir de sauvegardes

**Une boîte à outils en ligne de commande pour extraire des bases de données Android et les convertir en fichiers XML compatibles avec des applications de restauration.**

---

![Version](https://img.shields.io/badge/version-1.7-2563EB?style=for-the-badge)
![Statut](https://img.shields.io/badge/statut-stable-15803D?style=for-the-badge)
![Plateforme](https://img.shields.io/badge/plateforme-Android-166534?style=for-the-badge)

---

[Présentation](#présentation) · [Fonctionnalités](#fonctionnalités) · [Outils](#outils) · [Prérequis](#prérequis) · [Guide-dutilisation](#guide-dutilisation) · [Structure-du-projet](#structure-du-projet) · [Licence](#licence)

</div>

---

## Sommaire

- [Présentation](#présentation)
- [Fonctionnalités](#fonctionnalités)
- [Outils](#outils)
- [Prérequis](#prérequis)
- [Guide d’utilisation](#guide-dutilisation)
  - [Extraire les bases de données](#1-extraire-les-bases-de-données)
  - [Convertir le journal d’appels](#2-convertir-le-journal-dappels)
  - [Convertir les SMS et MMS](#3-convertir-les-sms-et-mms)
- [Bonnes pratiques](#bonnes-pratiques)
- [Structure du projet](#structure-du-projet)
- [Licence](#licence)

## Présentation

**restoreTools** regroupe des utilitaires en ligne de commande dédiés à la récupération de données Android. La suite permet d’extraire des bases de données depuis des images de sauvegarde, puis de convertir les données de contacts/journaux d’appels et de SMS/MMS en fichiers XML destinés à des applications de restauration compatibles.

> [!NOTE]
> Les noms et arguments des commandes ci-dessous sont donnés à titre indicatif. Ils peuvent varier selon votre installation et la version des outils disponibles.

## Fonctionnalités

- 🧩 Extraction de contenu depuis des images de systèmes de fichiers **YAFFS** (notamment des sauvegardes de recovery).
- 🔎 Recherche des bases de données de contacts et de SMS dans une image brute.
- ☎️ Conversion de `contacts2.db` en fichier XML de journal d’appels.
- 💬 Conversion de `mmssms.db` en fichier XML de messages SMS/MMS.

## Outils

| Outil | Donnée d’entrée | Résultat | Application de restauration indiquée |
|:--|:--|:--|:--|
| `extract` | Image YAFFS ou image brute | Bases `contacts2.db` et `mmssms.db` recherchées/extraites | — |
| `callog2xml` | `contacts2.db` | Journal d’appels au format XML | [Call Logs Backup & Restore](http://goo.gl/MOKKJ) |
| `mmssms2xml` | `mmssms.db` | Messages au format XML | [SMS Backup & Restore](http://goo.gl/ZO5cy) |

## Prérequis

Avant de commencer, prévoyez :

- 📦 une sauvegarde de recovery ou les bases de données Android à convertir ;
- 💻 un environnement dans lequel les outils `extract`, `callog2xml` et/ou `mmssms2xml` sont disponibles ;
- 📱 un accès au stockage du téléphone cible ;
- ✅ l’application de restauration correspondante, installée sur ce téléphone.

## Guide d’utilisation

Le parcours général est le suivant : **image de sauvegarde → bases de données → fichiers XML → restauration sur l’appareil**.

### 1. Extraire les bases de données

Si vous disposez d’une image de sauvegarde, lancez l’outil d’extraction :

```bash
extract <image_sauvegarde>
```

Selon le type d’image, l’outil extrait le contenu YAFFS ou recherche les bases de données de contacts et de SMS/MMS.

### 2. Convertir le journal d’appels

À partir de `contacts2.db`, générez le fichier XML :

```bash
callog2xml contacts2.db
```

Copiez ensuite le fichier XML généré dans un emplacement accessible sur le téléphone. Ouvrez **Call Logs Backup & Restore**, puis lancez la restauration depuis l’application.

### 3. Convertir les SMS et MMS

À partir de `mmssms.db`, générez le fichier XML :

```bash
mmssms2xml mmssms.db
```

Copiez ensuite le fichier XML généré dans un emplacement accessible sur le téléphone. Ouvrez **SMS Backup & Restore**, puis lancez la restauration depuis l’application.

> ⚠️ Le nom et le chemin du fichier XML de sortie dépendent de l’outil et de votre installation. Vérifiez le résultat de la commande avant de le transférer.

## Bonnes pratiques

- 🔒 Manipulez les sauvegardes et fichiers XML avec précaution : ils peuvent contenir des données personnelles.
- 🗂️ Conservez une copie intacte de la sauvegarde et des bases d’origine avant toute conversion.
- 🔍 Vérifiez que l’application cible prend en charge le format XML produit avant de lancer une restauration.
- 🧪 Si possible, testez la procédure sur une copie de vos données.

## Structure du projet

```text
restoreTools/
├── README.md
├── LICENSE
├── CHANGELOG.md
├── bin/
│   ├── extract
│   ├── callog2xml
│   └── mmssms2xml
├── src/
│   ├── extract/
│   ├── callog2xml/
│   ├── mmssms2xml/
│   └── common/
├── docs/
│   ├── usage.md
│   └── formats-xml.md
├── samples/
│   ├── contacts2.db
│   └── mmssms.db
└── tests/
```

## Licence

Copyright (C) 2026 TheMadDoG.tmdg.

**restoreTools pour Android · version 1.7 · stable**
