#!/bin/bash
# Reparación Get One Contractor — arregla Bun (203/EXEC) y el Caddyfile.
# Idempotente: se puede correr más de una vez sin daño.
echo "== Reparación Get One Contractor =="
BUN_REAL="$(readlink -f /usr/local/bin/bun)"
echo "bun real: $BUN_REAL"
install -m 0755 "$BUN_REAL" /usr/local/bin/bun
/usr/local/bin/bun --version
cat > /etc/caddy/Caddyfile <<'CADDY'
getonecontractor.com {
	@legal path /privacy.html /terms.html /delete-account.html
	handle @legal {
		root * /var/www/goc-site
		file_server
	}
	handle {
		reverse_proxy 127.0.0.1:8080
	}
}
www.getonecontractor.com {
	redir https://getonecontractor.com{uri} permanent
}
CADDY
caddy validate --config /etc/caddy/Caddyfile
systemctl daemon-reload
systemctl enable --now goc-host
systemctl reload caddy || systemctl restart caddy
ufw allow 22/tcp >/dev/null; ufw allow 80/tcp >/dev/null; ufw allow 443/tcp >/dev/null; ufw --force enable >/dev/null
sleep 3
curl -s http://127.0.0.1:8080/healthz; echo
systemctl is-active goc-host caddy
echo "== Fin de la reparación =="
