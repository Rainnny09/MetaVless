#!/bin/bash

PROJECT_ID=$(gcloud config get-value project)
SERVICE_NAME="v2ray-cr"
REGION="asia-southeast1"

echo "Deploying to Cloud Run..."

gcloud run deploy $SERVICE_NAME \
  --source . \
  --platform managed \
  --region $REGION \
  --allow-unauthenticated \
  --port 8080 \
  --memory 256Mi \
  --cpu 1 \
  --max-instances 1 \
  --timeout 3600

URL=$(gcloud run services describe $SERVICE_NAME --platform managed --region $REGION --format 'value(status.url)')
echo ""
echo "=== DEPLOY DONE ==="
echo "URL: $URL"
echo "VLESS Link:"
echo "vless://d2a3b4c5-6d7e-8f90-a1b2-c3d4e5f6a7b8@$(echo $URL | sed 's|https://||') :443?encryption=none&security=tls&type=ws&host=$(echo $URL | sed 's|https://||')&path=%2Fapi%2Fv1%2Fuserdata&sni=$(echo $URL | sed 's|https://||')#GCP-CloudRun"
