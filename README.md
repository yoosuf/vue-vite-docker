# Vue 3 + TypeScript + Vite

This template should help get you started developing with Vue 3 and TypeScript in Vite. The template uses Vue 3 `<script setup>` SFCs, check out the [script setup docs](https://v3.vuejs.org/api/sfc-script-setup.html#sfc-script-setup) to learn more.

Learn more about the recommended Project Setup and IDE Support in the [Vue Docs TypeScript Guide](https://vuejs.org/guide/typescript/overview.html#project-setup).

---

## Running with Docker Compose

This project uses a single `app` service in `docker-compose.yml` that supports both development and production modes via build arguments.

### Development Mode
Start the Vite dev server with hot reload:

```sh
BUILD_MODE=dev NODE_ENV=development docker compose up --build
```
- Access the app at: http://localhost:5173
- Changes to your source files will reflect live.

### Production Mode
Build and serve the app with Nginx:

```sh
BUILD_MODE=production NODE_ENV=production docker compose up --build
```
- Access the app at: http://localhost:3000

### Notes
- Make sure Docker and Docker Compose are installed.
- The `BUILD_MODE` variable controls which Docker build stage is used (`dev-builder` for development, `production` for production).
- The `NODE_ENV` variable sets the environment inside the container.
- Both ports 5173 (dev) and 3000 (prod) are exposed; use the appropriate one for your mode.
