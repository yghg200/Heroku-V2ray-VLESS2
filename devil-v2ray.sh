#!/bin/sh

#Config v2ray
# Set default UUID and PORT if not provided
UUID=${UUID:-"550e8400-e29b-41d4-a716-446655440000"}
PORT=${PORT:-8080}   
rm -rf /etc/xray/config.json
cat << EOF > /etc/xray/config.json
{
  "inbounds": [
    {
      "port": $PORT,
      "protocol": "vless",
      "settings": {
        "decryption": "none",
        "clients": [
          {
            "id": "$UUID"
          }
        ]
      },
      "streamSettings": {
        "network": "ws"
      }
    }
  ],
  "outbounds": [
    {
      "protocol": "freedom"
    }
  ]
}
EOF

#run v2ray server

xray -c /etc/xray/config.json
