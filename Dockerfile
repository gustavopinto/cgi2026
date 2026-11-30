FROM nginx:alpine

# Site estático: página inicial e a apresentação (slides/).
COPY index.html /usr/share/nginx/html/
COPY slides/ /usr/share/nginx/html/slides/

# Template de configuração do nginx (a porta vem do Railway via $PORT)
COPY nginx.conf.template /etc/nginx/templates/default.conf.template

# Railway injeta PORT; default 8080 para rodar local
ENV PORT=8080
EXPOSE 8080

# A imagem oficial do nginx processa /etc/nginx/templates/*.template
# com envsubst no entrypoint.
CMD ["nginx", "-g", "daemon off;"]
