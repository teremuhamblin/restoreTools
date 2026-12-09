# restoreTools
* **Pour Android**

---

![Version](https://img.shields.io/badge/version-1.7-blue)
![Statut](https://img.shields.io/badge/statut-stable-darkgreen)
![Plateforme](https://img.shields.io/badge/plateforme-Android-darkgreen)

---

**restoreTools** est une suite d'utilitaires en ligne de commande. Elle convertit les bases de données Android (SMS/MMS, contacts et journaux d'appels) en fichiers XML. Les applications de sauvegarde et de restauration courantes savent lire ces fichiers.

## Sommaire

- [Fonctionnalités](#fonctionnalités)
- [Composants](#composants)
- [Prérequis](#prérequis)
- [Utilisation](#utilisation)
- [Structure du projet](#structure-du-projet)
- [Licence](#licence)

## Fonctionnalités

- Extraction d'images de systèmes de fichiers YAFFS (sauvegardes de recovery).
- Recherche des bases SMS et contacts dans une image brute.
- Conversion de `contacts2.db` en journal d'appels XML.
- Conversion de `mmssms.db` en journal de SMS XML.

## Composants

| Outil | Entrée | Sortie | Application cible |
|---|---|---|---|
| `extract` | Image YAFFS / image brute | Bases `contacts2.db`, `mmssms.db` | n/a |
| `callog2xml` | `contacts2.db` | Journal d'appels XML | [Call Logs Backup & Restore](http://goo.gl/MOKKJ) |
| `mmssms2xml` | `mmssms.db` | Journal de SMS XML | [SMS Backup & Restore](http://goo.gl/ZO5cy) |

## Prérequis

- Une sauvegarde de recovery ou les bases de données Android à convertir.
- Un accès à la carte SD (ou au stockage) du téléphone cible.
- L'application de restauration correspondante, installée sur le téléphone.

## Utilisation

### 1. Extraire les bases de données

```bash
extract <image_sauvegarde>
```

L'outil extrait le contenu de l'image YAFFS, ou y recherche les bases de contacts et de SMS.

### 2. Restaurer le journal d'appels

1. Convertir la base : `callog2xml contacts2.db`
2. Copier le fichier XML généré sur la carte SD du téléphone.
3. Lancer *Call Logs Backup & Restore* et restaurer le journal.

### 3. Restaurer les SMS

1. Convertir la base : `mmssms2xml mmssms.db`
2. Copier le fichier XML généré sur la carte SD du téléphone.
3. Lancer *SMS Backup & Restore* et restaurer les messages.

> Les noms et arguments des commandes ci-dessus sont indicatifs. Adaptez-les à votre installation.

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

Copyright (C) 2012 Lev Shamardin.

**restoreTools pour Android — v1.7 stable**
