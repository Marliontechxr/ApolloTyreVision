#!/bin/bash
# Quick health check script for Apollo Vision System

echo "🔍 Apollo System Health Check"
echo "=============================="

# Check services
echo ""
echo "📊 Service Status:"
echo "-----------------"
systemctl is-active vision-backend.service && echo "✅ Vision Backend: Running" || echo "❌ Vision Backend: Not Running"
systemctl is-active dashboard.service && echo "✅ Dashboard: Running" || echo "❌ Dashboard: Not Running"

# Check API health
echo ""
echo "🌐 API Health:"
echo "--------------"
curl -s http://localhost:8000/health | python3 -m json.tool 2>/dev/null || echo "❌ API not responding"

# Check disk space
echo ""
echo "💾 Disk Space:"
echo "--------------"
df -h / | tail -1

# Check memory
echo ""
echo "🧠 Memory Usage:"
echo "----------------"
free -h | head -2

# Check camera
echo ""
echo "📷 Camera Devices:"
echo "------------------"
ls -la /dev/video* 2>/dev/null || echo "No video devices found"

# Recent logs
echo ""
echo "📋 Recent Errors (last 5):"
echo "--------------------------"
journalctl -u vision-backend -p err --no-pager -n 5 2>/dev/null || echo "No recent errors"
