FROM v2fly/v2fly-core:latest

# Copy config
COPY config.json /etc/v2ray/config.json

# Cloud Run uses port 8080
ENV PORT 8080

# Start v2ray
ENTRYPOINT ["v2ray", "run", "-config", "/etc/v2ray/config.json"]
