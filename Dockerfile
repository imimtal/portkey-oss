FROM docker.io/portkeyai/gateway:latest

RUN apk add --no-cache nginx gettext

COPY nginx.conf.template /etc/nginx/http.d/default.conf.template

EXPOSE 8080

ENTRYPOINT []
CMD ["/bin/sh", "-c", "envsubst '${GATEWAY_TOKEN}' < /etc/nginx/http.d/default.conf.template > /etc/nginx/http.d/default.conf && nginx && exec npm run start:node"]
