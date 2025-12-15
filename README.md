# Apollo Tyres - Real-time Tyre Mark Monitoring System

Industrial-grade computer vision IoT system running on Raspberry Pi 5.

## Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    Raspberry Pi 5                            │
│  ┌──────────────────┐    ┌──────────────────────────────┐   │
│  │  Vision Backend  │    │     Next.js Dashboard        │   │
│  │  (FastAPI+OpenCV)│◄──►│     (React + R3F)            │   │
│  │  Port: 8000      │    │     Port: 3000               │   │
│  └────────┬─────────┘    └──────────────────────────────┘   │
│           │                                                  │
│  ┌────────▼─────────┐    ┌──────────────────────────────┐   │
│  │ Logitech C922    │    │       SQLite Database        │   │
│  │ Pro Camera       │    │       (apollo.db)            │   │
│  └──────────────────┘    └──────────────────────────────┘   │
└─────────────────────────────────────────────────────────────┘
              │
              ▼ Pi Connect / Network
┌─────────────────────────────────────────────────────────────┐
│              Remote Stakeholders (3-4 devices)              │
│                    Browser Access                           │
└─────────────────────────────────────────────────────────────┘
```

## Hardware Requirements

- **Compute**: Raspberry Pi 5 (8GB RAM, 256GB SD)
- **OS**: Raspberry Pi OS 64-bit (GUI)
- **Camera**: Logitech C922 Pro
- **Power**: Official Pi 5 PSU (recommended: UPS HAT for mission-critical)

## Project Structure

```
apollo/
├── frontend/          # Next.js dashboard with R3F
├── backend/           # FastAPI + OpenCV vision service
├── logs/              # Application logs
├── scripts/           # Deployment & utility scripts
└── deploy/            # systemd services & configs
```

## Quick Start (Development - Mac)

```bash
# Backend
cd backend
source venv/bin/activate
python main.py

# Frontend (separate terminal)
cd frontend
npm run dev
```

## Production Deployment (Raspberry Pi 5)

1. Copy project to Pi:
```bash
scp -r apollo/ pi@<pi-ip>:/home/pi/
```

2. Run deployment script:
```bash
ssh pi@<pi-ip>
cd /home/pi/apollo
sudo bash scripts/deploy.sh
```

3. Verify services:
```bash
bash scripts/health-check.sh
```

## Services

| Service | Port | Description |
|---------|------|-------------|
| Dashboard | 3000 | Next.js web interface |
| Vision API | 8000 | FastAPI + OpenCV backend |

## API Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/health` | GET | System health check |
| `/api/status` | GET | Detailed system status |
| `/api/video/stream` | GET | Live MJPEG video stream |
| `/api/video/snapshot` | GET | Current frame as JPEG |
| `/api/detections` | GET | Detection logs |
| `/api/logs` | GET | System logs |

## Key Features

- ✅ Auto-starts on reboot (systemd)
- ✅ Auto-restarts on crash
- ✅ Runs without SSH/terminal
- ✅ Threaded camera capture (no deadlocks)
- ✅ Log rotation configured
- ✅ Health monitoring endpoint
- ✅ 3-4 concurrent users supported

## Monitoring Commands

```bash
# Service status
sudo systemctl status vision-backend
sudo systemctl status dashboard

# Live logs
sudo journalctl -u vision-backend -f
sudo journalctl -u dashboard -f

# Restart services
sudo systemctl restart vision-backend
sudo systemctl restart dashboard
```

## Tech Stack

- **Frontend**: Next.js 15, TypeScript, Tailwind CSS, React Three Fiber
- **Backend**: Python, FastAPI, OpenCV, SQLite
- **Infrastructure**: systemd, logrotate

---

**Apollo Tyres © 2024**
