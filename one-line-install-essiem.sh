#!/bin/bash
echo "================================================"
echo "   ESSIEM SYSTEMS - MT5 SERVER (OUR IMAGE)"
echo "================================================"
echo "One-Line Installation with ESSIEM built image..."
echo ""

# Install Docker and run OUR ESSIEM image
apt update && apt install -y curl
curl -fsSL https://get.docker.com -o get-docker.sh && sh get-docker.sh
systemctl enable docker && systemctl start docker
sleep 10

# Run OUR ESSIEM MT5 Server from Docker Hub
docker run -d \
    --name essiem-mt5 \
    --restart unless-stopped \
    -e VNC_PASSWORD=essiem123 \
    -p 6080:3000 \
    -v essiem-mt5-data:/home/mt5/program \
    essiem1/essiem-mt5-vnc:latest

IP_ADDRESS=$(hostname -I | awk '{print $1}')

echo ""
echo "✅ INSTALLATION COMPLETE!"
echo "🌐 Access: https://$IP_ADDRESS:6080/vnc.html"
echo "🔑 Password: essiem123"
echo ""
echo "🚀 Using ESSIEM built image from Docker Hub!"
