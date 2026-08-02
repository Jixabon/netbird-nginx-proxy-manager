FROM netbirdio/netbird:rootless-latest AS netbird
FROM jlesage/nginx-proxy-manager:latest

COPY --from=netbird /usr/local/bin/netbird /usr/local/bin/netbird
COPY --from=netbird /usr/local/bin/netbird-manager /usr/local/bin/netbird-manager

COPY netbird-service /etc/services.d/netbird
RUN chmod +x /etc/services.d/netbird/run
