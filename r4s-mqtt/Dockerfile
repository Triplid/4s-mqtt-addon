ARG BUILD_FROM=ghcr.io/hassio-addons/base:14.2.0
FROM $BUILD_FROM

RUN apk add --no-cache python3 py3-pip bluez mosquitto-clients jq

COPY run.sh /run.sh
RUN chmod a+x /run.sh

CMD [ "/run.sh" ]
