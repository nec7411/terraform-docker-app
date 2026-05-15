#!/bin/bash
set -e

apt-get update -y
apt-get install -y docker.io

systemctl start docker
systemctl enable docker

mkdir -p /opt/devops-app

cat > /opt/devops-app/index.html <<'HTML'
<!DOCTYPE html>
<html>
<head>
  <title>DevOps Demo App</title>
</head>
<body>
  <h1>DevOps Demo App</h1>
  <p>Hello from Docker on AWS EC2</p>
  <p>Deployed with Terraform</p>
  <p>Server: Ubuntu + Docker</p>
</body>
</html>
HTML

docker run -d \
  --name devops-demo-app \
  --restart always \
  -p 80:80 \
  -v /opt/devops-app/index.html:/usr/share/nginx/html/index.html \
  nginx:alpine
