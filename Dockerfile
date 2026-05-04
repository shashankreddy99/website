##FROM node:21.5-bullseys AS build
FROM node:21-bullseye AS build 

WORKDIR /app

COPY package*.json ./

RUN --mount=type=cache,target=/app/.npm \
  npm set cache app/.npm && \
  npm install


COPY . .


RUN npm run build 


## STAGE 2

FROM nginxinc/nginx-unprivileged:1.24-bullseye-perl

EXPOSE 8080

COPY --from=build /app/dist /usr/share/nginx/html  
