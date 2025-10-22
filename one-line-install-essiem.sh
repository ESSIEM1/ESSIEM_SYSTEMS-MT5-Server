#!/bin/bash
echo "================================================"
echo "   ESSIEM SYSTEMS - MT5 SERVER (OUR IMAGE)"
echo "================================================"
echo "One-Line Installation with ESSIEM image"
echo ""

apt update && apt install -y curl git
curl -fsSL https://get.docker.com -o get-docker.sh && sh get-docker.sh
systemctl enable docker && systemctl start docker
sleep 10

# Check if our image exists, if not, clone and build it
if ! docker image inspect essiem/mt5-vnc:latest >/dev/null 2>&1; then
    echo "📦 Our ESSIEM image not found, building from source..."
    cd /tmp
    git clone https://github.com/ESSIEM1/ESSIEM_SYSTEMS-MT5-Server.git
    cd ESSIEM_SYSTEMS-MT5-Server
    docker build -t essiem/mt5-vnc:latest .
fi

# Run OUR ESSIEM MT5 Server
docker run -d \
    --name essiem-mt5 \
    --restart unless-stopped \
    -e VNC_PASSWORD=essiem123 \
    -p 6080:3000 \
    -v essiem-mt5-data:/home/mt5/program \
    essiem/mt5-vnc:latest

IP_ADDRESS=$(hostname -I | awk '{print $1}')

echo ""
echo "✅ INSTALLATION COMPLETE!"
echo "🌐 Access: https://$IP_ADDRESS:6080/vnc.html"
echo "🔑 Password: essiem123"
echo ""
