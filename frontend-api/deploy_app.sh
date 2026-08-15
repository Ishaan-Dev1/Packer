#!/bin/bash
git clone https://github.com/Ishaan15-dev/frontend-api.git
cd frontend-api
make install
npm run build
sudo npm install -g serve
echo "=== Creating Systemd Service ==="
sudo tee /etc/systemd/system/frontend.service > /dev/null <<EOL
[Unit]
Description=OT-MICROSERVICES Frontend ReactJS Service
After=network.target

[Service]
User=ubuntu
WorkingDirectory=/home/ubuntu/frontend-api
ExecStart=/usr/bin/serve -s /home/ubuntu/frontend-api/build -l 3000
Restart=on-failure
RestartSec=5

[Install]
WantedBy=multi-user.target
EOL

echo "=== Enabling and Reloading Frontend Service ==="
sudo systemctl daemon-reload
sudo systemctl enable frontend.service
