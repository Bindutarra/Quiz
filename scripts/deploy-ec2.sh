#!/usr/bin/env bash
ssh ubuntu@$1 << 'EOF'
cd /home/ubuntu/your-repo
git pull origin main
docker-compose -f docker-compose.prod.yml pull
docker-compose -f docker-compose.prod.yml up -d --remove-orphans
EOF
