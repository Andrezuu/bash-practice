#!/bin/bash

if [ -z "$1" ]; then
    echo "Uso: $0 nombre_servicio"
    exit 1
fi

SERVICE="$1"
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
LOGFILE="service_status.log"

STATUS=$(systemctl is-active "$SERVICE")

echo "$TIMESTAMP - Servicio: $SERVICE - Estado: $STATUS" >> "$LOGFILE"

if [ "$STATUS" = "active" ]; then
    echo "✔ El servicio '$SERVICE' está activo."
else
    echo "❌ ALERTA: El servicio '$SERVICE' está INACTIVO."

    # Enviar correo via Mailtrap API
    curl -s -X POST "https://send.api.mailtrap.io/api/send" \
      --header "Authorization: Bearer 5e3b1725c588ea8b1f016ecee1c064e6" \
      --header "Content-Type: application/json" \
      --data-raw "{
            \"from\": {\"email\": \"hello@demomailtrap.co\", \"name\": \"Sistema\"},
            \"to\": [{\"email\": \"andressanchez1@upb.edu\", \"name\": \"Admin\"}],
            \"subject\": \"ALERTA: Servicio $SERVICE caído\",
            \"text\": \"El servicio $SERVICE está caído desde $TIMESTAMP\"
          }"
fi

