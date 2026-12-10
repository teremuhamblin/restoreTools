#!/usr/bin/env bash
set -euo pipefail

required_files=(
  README.md
  CHANGELOG.md
  docs/usage.md
  docs/formats-xml.md
  src/extract/README.md
  src/callog2xml/README.md
  src/mmssms2xml/README.md
  src/common/README.md
  .github/CONTRIBUTING.md
  .github/CODE_OF_CONDUCT.md
  .github/SECURITY.md
  .github/SUPPORT.md
)

for file in "${required_files[@]}"; do
  if [[ ! -s "$file" ]]; then
    echo "ERREUR: fichier requis absent ou vide : $file" >&2
    exit 1
  fi
done

echo "OK: fichiers de documentation et de gouvernance présents."

for command_name in extract callog2xml mmssms2xml; do
  if ! grep -Fq "$command_name" README.md; then
    echo "ERREUR: la commande '$command_name' n’est pas mentionnée dans README.md." >&2
    exit 1
  fi
done

echo "OK: le README documente les trois commandes prévues."

# Le dépôt traite potentiellement des données personnelles. N’accepter aucune
# base SQLite dans le dossier d’échantillons publié ; créer des fixtures
# synthétiques uniquement après définition d’une politique de test adaptée.
if [[ -d samples ]] && find samples -type f \( -iname '*.db' -o -iname '*.sqlite' -o -iname '*.sqlite3' \) -print -quit | grep -q .; then
  echo "ERREUR: une base de données est présente sous samples/. Ne publiez aucune base réelle. Utilisez des fixtures synthétiques hors des échantillons distribués." >&2
  exit 1
fi

echo "OK: aucun fichier de base de données dans samples/."
