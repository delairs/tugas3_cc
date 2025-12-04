FROM nginx:1.25-alpine

RUN apk update && apk add --no-cache supervisor

COPY nginx.conf /etc/nginx/conf.d/default.conf

COPY html/ /usr/share/nginx/html/

RUN mkdir -p /usr/share/nginx/html/logs

RUN touch /var/log/nginx/my_access.log \
    && chmod 644 /var/log/nginx/my_access.log

RUN ln -sf /var/log/nginx/my_access.log /usr/share/nginx/html/logs/access.log

COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf
COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 80

ENTRYPOINT ["/bin/sh", "/start.sh"]
