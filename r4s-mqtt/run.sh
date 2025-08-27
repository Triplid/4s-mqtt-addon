#!/usr/bin/env bash
set -e

CONFIG_PATH=/data/options.json

MQTT_HOST=$(jq -r .mqtt_host $CONFIG_PATH)
MQTT_USER=$(jq -r .mqtt_user $CONFIG_PATH)
MQTT_PASS=$(jq -r .mqtt_pass $CONFIG_PATH)
DEVICE_MAC=$(jq -r .device_mac $CONFIG_PATH)

echo "Starting R4S MQTT bridge..."
echo "MQTT host: $MQTT_HOST"
echo "Device: $DEVICE_MAC"

# Заглушка — здесь должен быть код, который коннектится к кофеварке по BLE и публикует в MQTT
# Например, python3 /app/r4s-mqtt.py

while true; do
  echo "Publishing fake state to MQTT..."
  mosquitto_pub -h "$MQTT_HOST" -u "$MQTT_USER" -P "$MQTT_PASS" -t "r4s/cm1525s/state" -m "{ \"power\": \"on\" }"
  sleep 30
done
