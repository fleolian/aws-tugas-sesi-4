#!/bin/bash
set -e

APP_DIR="/opt/aws-tugas-sesi-4"

cat > /etc/systemd/system/aws-tugas-sesi-4.service <<EOF
[Unit]
Description=AWS Tugas Sesi 4 Application
After=network.target

[Service]
WorkingDirectory=$APP_DIR
ExecStart=/usr/bin/python3 $APP_DIR/app.py
Restart=always
User=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable aws-tugas-sesi-4
systemctl restart aws-tugas-sesi-4
