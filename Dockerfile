FROM nginx:alpine

WORKDIR /usr/share/nginx/html

COPY . /usr/share/nginx/html/

RUN rm -f /usr/share/nginx/html/Dockerfile \
    /usr/share/nginx/html/cloudbuild.yaml \
    /usr/share/nginx/html/.dockerignore

RUN printf 'server {\n\
    listen ${PORT};\n\
    listen [::]:${PORT};\n\
    server_name localhost;\n\
    root /usr/share/nginx/html;\n\
    index index.html;\n\
}\n' > /etc/nginx/conf.d/default.conf

EXPOSE 8080

CMD ["/bin/sh", "-c", "export PORT=${PORT:-8080} && envsubst '${PORT}' < /etc/nginx/conf.d/default.conf > /tmp/default.conf && mv /tmp/default.conf /etc/nginx/conf.d/default.conf && nginx -g 'daemon off;'"]
