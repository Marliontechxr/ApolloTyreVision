#!/bin/bash
# Apollo Tyres Vision System - RPI5 Deployment Script
# Run with sudo on Raspberry Pi 5

set -e

INSTALL_DIR="/home/pi/apollo"
SERVICE_DIR="/etc/systemd/system"
LOG_DIR="/home/pi/apollo/logs"

echo "🚀 Apollo Tyres Vision System - Deployment"
echo "==========================================="

# Create directories
echo "📁 Creating directories..."
mkdir -p $LOG_DIR
chown -R pi:pi $INSTALL_DIR

# Install Python dependencies
echo "🐍 Installing Python dependencies..."
cd $INSTALL_DIR/backend
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
deactivate

# Build Next.js frontend
echo "⚛️ Building Next.js frontend..."
cd $INSTALL_DIR/frontend
npm install
npm run build

# Install systemd services
echo "⚙️ Installing systemd services..."
cp $INSTALL_DIR/deploy/vision-backend.service $SERVICE_DIR/
cp $INSTALL_DIR/deploy/dashboard.service $SERVICE_DIR/

# Install logrotate config
echo "📋 Setting up log rotation..."
cp $INSTALL_DIR/deploy/logrotate-apollo /etc/logrotate.d/apollo

# Enable and start services
echo "🔧 Enabling services..."
systemctl daemon-reload
systemctl enable vision-backend.service
systemctl enable dashboard.service

echo "🚀 Starting services..."
systemctl start vision-backend.service
sleep 3
systemctl start dashboard.service

# Verify
echo ""
echo "✅ Deployment complete!"
echo ""
echo "Service Status:"
systemctl status vision-backend.service --no-pager || true
systemctl status dashboard.service --no-pager || true

echo ""
echo "📊 Access Points:"
echo "   Dashboard:  http://localhost:3000"
echo "   API:        http://localhost:8000"
echo "   Health:     http://localhost:8000/health"
echo ""
echo "📝 Useful commands:"
echo "   sudo systemctl status vision-backend"
echo "   sudo systemctl status dashboard"
echo "   sudo journalctl -u vision-backend -f"
echo "   sudo journalctl -u dashboard -f"
