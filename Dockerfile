# Stage 1: Development builder
FROM node:20-alpine AS dev
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
# Expose Vite dev server port
EXPOSE 5173
CMD ["npm", "run", "dev", "--", "--host"]

# Stage 2: Production builder
FROM node:20-alpine AS prod-builder
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

# Stage 3: Nginx for production
FROM nginx:1.25-alpine AS production
COPY --from=prod-builder /app/dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/nginx.conf
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
