
# Build Angular application
FROM node:22-alpine AS build

WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .
RUN npm run build

# Production Nginx image
FROM nginx:alpine

COPY --from=build /app/dist/ /tmp/dist/

RUN mkdir -p /usr/share/nginx/html \
    && INDEX=$(find /tmp/dist -name index.html -print -quit) \
    && test -n "$INDEX" \
    && cp -r "$(dirname "$INDEX")"/. /usr/share/nginx/html/ \
    && rm -rf /tmp/dist

COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
