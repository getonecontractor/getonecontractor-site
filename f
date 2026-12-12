#!/bin/bash
# Correccion del .env: quita un posible punto o espacio entre
# RESEND_API_KEY= y la clave, reinicia el servicio y verifica.
sed -i 's/^RESEND_API_KEY=\./RESEND_API_KEY=/' /opt/goc/app/.env
sed -i 's/^RESEND_API_KEY=\./RESEND_API_KEY=/' /opt/goc/app/.env
sed -i 's/^RESEND_API_KEY= /RESEND_API_KEY=/' /opt/goc/app/.env
systemctl restart goc-host
sleep 2
echo "== inicio de la primera linea =="
cut -c1-16 /opt/goc/app/.env | head -1
echo "== servicio =="
systemctl is-active goc-host
