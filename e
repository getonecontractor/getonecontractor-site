#!/bin/bash
# Prepara el .env del servidor: escribe la plantilla y deja la primera
# linea lista para que el dueño escriba la clave de Resend en nano.
cat > /opt/goc/app/.env <<'EOF'
RESEND_API_KEY=
VAPID_SUBJECT=mailto:support@getonecontractor.com
VAPID_PUBLIC_KEY=
VAPID_PRIVATE_KEY=
DEEPGRAM_API_KEY=
INFERENCE_API_KEY=
EOF
chmod 600 /opt/goc/app/.env
echo "== .env listo: falta escribir la clave en la primera linea =="
