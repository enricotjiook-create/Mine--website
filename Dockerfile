FROM nginx:alpine
COPY index.html /usr/share/nginx/html/
EXPOSE 8080
CMD ["sh", "-c", "sed -i 's/80/8080/g' /etc/nginx/conf.d/default.conf && nginx -g 'daemon off;'"]

