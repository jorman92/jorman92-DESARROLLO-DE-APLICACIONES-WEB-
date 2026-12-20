#!/bin/bash
# ============================================================
#  Subir el proyecto a GitHub  -  Semana 2 / Desarrollo Web
#  Uso:  bash publicar.sh  (desde la carpeta del proyecto)
# ============================================================
set -e

REPO_URL="${1:-}"

if [ -z "$REPO_URL" ]; then
  echo "=============================================="
  echo " FALTA LA URL DEL REPOSITORIO"
  echo "=============================================="
  echo
  echo "Paso 1 - Creá el repositorio en https://github.com/new"
  echo "   - Nombre sugerido:  semana2-desarrollo-web"
  echo "   - Visibilidad: Public (o Private, segun tu curso)"
  echo "   - NO tildes README / .gitignore / LICENSE"
  echo
  echo "Paso 2 - Volvé a correr el script pasando la URL:"
  echo "   bash publicar.sh https://github.com/TU_USUARIO/semana2-desarrollo-web.git"
  exit 1
fi

echo ">> Configurando el remoto..."
git remote remove origin 2>/dev/null || true
git remote add origin "$REPO_URL"

echo ">> Preparando la rama main..."
git branch -M main

echo ">> Subiendo el codigo..."
git push -u origin main

echo
echo "=============================================="
echo " LISTO. Tu repositorio:"
echo " $REPO_URL"
echo "=============================================="
echo
echo "Para publicar la pagina (opcional):"
echo "  1. Entrá al repositorio en GitHub"
echo "  2. Settings -> Pages"
echo "  3. Source: rama  main  /  carpeta (root)"
echo "  4. Save  ->  la pagina queda online en:"
echo "     https://TU_USUARIO.github.io/semana2-desarrollo-web/"
