#!/bin/bash
# ── Déploiement MAKTOUM-BTP sur o2switch via SSH/rsync ──
#
# Usage : ./deploy.sh
#
# Pré-requis :
#   - Accès SSH configuré sur o2switch (clé SSH ou mot de passe)
#   - rsync installé localement
#
# Configuration : modifiez les variables ci-dessous selon votre compte o2switch

# ═══════════════════════════════════════════════
# CONFIGURATION – À MODIFIER
# ═══════════════════════════════════════════════
O2SWITCH_USER="votre-utilisateur"          # Votre identifiant cPanel o2switch
O2SWITCH_HOST="${O2SWITCH_USER}.odns.fr"   # ou l'adresse IP de votre serveur
O2SWITCH_PORT=22                           # Port SSH (22 par défaut)
REMOTE_DIR="/home/${O2SWITCH_USER}/public_html"  # Dossier cible
                                           # Pour un sous-domaine : /home/${O2SWITCH_USER}/sous-domaine.votresite.com

# ═══════════════════════════════════════════════
# BUILD
# ═══════════════════════════════════════════════
echo "🔨 Build du site statique..."
docker run --rm -v "$(pwd):/app" -w /app node:22-alpine sh -c "npm ci && npm run build"

if [ $? -ne 0 ]; then
    echo "❌ Erreur lors du build. Déploiement annulé."
    exit 1
fi

echo "✅ Build terminé avec succès !"

# ═══════════════════════════════════════════════
# DÉPLOIEMENT
# ═══════════════════════════════════════════════
echo ""
echo "🚀 Déploiement vers o2switch..."
echo "   Hôte : ${O2SWITCH_HOST}"
echo "   Dossier : ${REMOTE_DIR}"
echo ""

rsync -avz --delete \
    --exclude='.well-known' \
    --exclude='cgi-bin' \
    -e "ssh -p ${O2SWITCH_PORT}" \
    build/ \
    "${O2SWITCH_USER}@${O2SWITCH_HOST}:${REMOTE_DIR}/"

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Déploiement réussi !"
    echo "🌐 Votre site est en ligne."
else
    echo ""
    echo "❌ Erreur lors du déploiement rsync."
    exit 1
fi
