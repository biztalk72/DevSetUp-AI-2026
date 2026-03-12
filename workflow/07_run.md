# Step 7: Run — Deploy and Run the Application

## Overview
Build, deploy, and run the application using Docker or native execution.

## Prerequisites
- All tests passing (Step 6)
- Docker installed (for containerized deployment)
- Code merged to main branch

## Process

### Option A: Run with Docker

#### 1. Create Dockerfile (if not exists)
```dockerfile
FROM node:20-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

FROM node:20-alpine
WORKDIR /app
COPY --from=builder /app/dist ./dist
COPY --from=builder /app/node_modules ./node_modules
EXPOSE 3000
CMD ["node", "dist/index.js"]
```

#### 2. Build and Run
```bash
# Build image
docker build -t my-app:latest .

# Run container
docker run -d \
  --name my-app \
  -p 3000:3000 \
  --env-file .env \
  my-app:latest

# Check logs
docker logs -f my-app

# Check health
curl http://localhost:3000/health
```

#### 3. Docker Compose (multi-service)
```bash
# Start all services
docker compose up -d

# View logs
docker compose logs -f

# Stop
docker compose down
```

### Option B: Run Natively

#### 1. Install Dependencies
```bash
npm install      # Node.js
pip install -r requirements.txt  # Python
go mod download  # Go
```

#### 2. Run in Development Mode
```bash
npm run dev      # Node.js (with hot reload)
python main.py   # Python
go run ./cmd/server  # Go
```

#### 3. Run in Production Mode
```bash
npm run build && npm start
gunicorn app:app --workers 4 --bind 0.0.0.0:8000
go build -o server ./cmd/server && ./server
```

### Post-Deploy Verification

#### 1. Health Check
```bash
curl -s http://localhost:3000/health | jq .
```

#### 2. Smoke Tests
```bash
# Run smoke test suite
npm run test:smoke
pytest tests/smoke/ -v
```

#### 3. Monitor
```bash
# Docker stats
docker stats my-app

# Application logs
docker logs -f my-app --tail 100

# System resources
htop
```

## Output
- Application running and accessible
- Health check passing
- Logs available for monitoring

## Next Steps
- Set up monitoring (Prometheus/Grafana, Datadog, etc.)
- Configure CI/CD for automated deployments
- Set up staging environment for pre-production testing
- Document operational runbooks
