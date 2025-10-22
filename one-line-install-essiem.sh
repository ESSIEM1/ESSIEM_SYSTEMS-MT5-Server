#!/bin/bash
echo "================================================"
echo "   ESSIEM SYSTEMS - MT5 SERVER"
echo "================================================"
echo "Using ESSIEM stable image - proven to work!"

apt update && apt install -y curl
curl -fsSL https://get.docker.com -o get-docker.sh && sh get-docker.sh
systemctl enable docker && systemctl start docker
sleep 10

docker stop essiem-mt5 2>/dev/null || true
docker rm essiem-mt5 2>/dev/null || true

# Use OUR working ESSIEM image
docker run -d \
    --name essiem-mt5 \
    --restart unless-stopped \
    -e VNC_PASSWORD=essiem123 \
    -p 6080:3000 \
    -v essiem-mt5-data:/home/mt5/program \
    essiem1/essiem-mt5-vnc:latest

sleep 20

IP_ADDRESS=$(hostname -I | awk '{print $1}')
echo ""
echo "✅ INSTALLATION COMPLETE!"
echo "🌐 MT5 Terminal: https://$IP_ADDRESS:6080/vnc.html"
echo "🔑 Password: essiem123"
echo ""
ec
