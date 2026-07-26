# 🎨 CANVA MOB - Visual PaperMob Design Studio

![Node.js](https://img.shields.io/badge/Node.js-18.x-green?style=for-the-badge&logo=node.js)
![TypeScript](https://img.shields.io/badge/TypeScript-5.0-blue?style=for-the-badge&logo=typescript)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![License](https://img.shields.io/badge/License-MIT-lightgrey?style=for-the-badge)
![PRs Welcome](https://img.shields.io/badge/PRs-Welcome-brightgreen?style=for-the-badge)

CANVA MOB is a professional, extensible Visual PaperMob Design Studio built with Node.js, TypeScript, and Firebase. It provides a highly capable, scalable, and customizable visual editor that utilizes a Canva-style interface to design, edit, and export `.pmob` projects.

---

## 🌟 Overview

CANVA MOB powers advanced visual editing functionalities directly in the browser with a robust backend architecture. It includes sandboxed plugins, keyframe animation, Firebase-backed persistent storage, and an elegant, unified JSON-based `.pmob` file format.

## ✨ Features

- **🎨 Pure HTML/CSS/JS Editor:** Fast and lightweight Canva-style frontend interface.
- **☁️ Firebase Backend Engine:** Real-time data sync with Firestore and Cloud Storage.
- **🔐 Built-in Authentication:** Firebase Auth support for secure user management.
- **🧩 Sandboxed Plugin System:** Expand capabilities with secure, event-driven plugins (similar to Figma and Obsidian).
- **🎞️ Keyframe Animation Engine:** Define sophisticated animations and preset motions with a flexible timeline.
- **📦 Universal `.pmob` Format:** Interoperable, JSON-based format for seamless imports and exports.
- **🚀 Docker Ready:** Fully optimized multi-stage Docker build for rapid deployment.
- **🛡️ Production Ready:** Security built-in with rate-limiting, secure cors, and structured logging.

---

## 🏗️ Architecture

```text
       +-----------------------------------------------------+
       |                  CANVA MOB CLIENT                   |
       |  +-------------+  +-------------+  +-------------+  |
       |  | Core Editor |  | Plugin Host |  |  Animations |  |
       |  +-------------+  +-------------+  +-------------+  |
       +--------------------------+--------------------------+
                                  |
                           HTTP / WebSockets
                                  |
       +--------------------------v--------------------------+
       |                  NODE.JS BACKEND                    |
       |  +-------------+  +-------------+  +-------------+  |
       |  | Express API |  | Auth / JWT  |  | File Upload |  |
       |  +-------------+  +-------------+  +-------------+  |
       +--------------------------+--------------------------+
                                  |
                           Firebase Admin
                                  |
       +--------------------------v--------------------------+
       |               FIREBASE INFRASTRUCTURE               |
       |  +-------------+  +-------------+  +-------------+  |
       |  |  Firestore  |  |   Storage   |  |  Functions  |  |
       |  +-------------+  +-------------+  +-------------+  |
       +-----------------------------------------------------+
```

---

## 📋 Prerequisites

Before you begin, ensure you have met the following requirements:
- **Node.js**: `v18.x` or later
- **npm** or **yarn**
- **Docker** (optional, for containerized deployments)
- A **Firebase** project

---

## 🚀 Quick Start

Get your environment up and running in 3 simple steps:

### 1. Clone & Install
```bash
git clone https://github.com/your-org/stitch_canva_mob_editor.git
cd stitch_canva_mob_editor
npm install
```

### 2. Configure Environment
```bash
cp .env.example .env
# Open .env and fill in your Firebase credentials and environment keys
```

### 3. Run the App
```bash
npm run dev
# Server will start on http://localhost:3000
```

---

## 🔥 Firebase Setup

To fully utilize CANVA MOB, you need to link it to a Firebase project.

1. **Create a project** in the [Firebase Console](https://console.firebase.google.com/).
2. **Enable Firestore** in Test mode (or Production with proper rules).
3. **Enable Firebase Storage** for handling uploads.
4. **Enable Firebase Authentication** (Email/Password or OAuth).
5. Generate a **Service Account Key**:
   - Go to `Project Settings` > `Service Accounts`.
   - Click `Generate new private key`.
   - Copy the values into your `.env` file under the `FIREBASE_*` variables.
6. Initialize Firebase tools (for deploying Functions):
   ```bash
   npm install -g firebase-tools
   firebase login
   firebase use --add
   ```

---

## 🐳 Docker Support

A production-ready Dockerfile is included for zero-downtime containerized deployments.

**Build the image:**
```bash
docker build -t canva-mob-backend .
```

**Run the container:**
```bash
docker run -p 3000:3000 --env-file .env canva-mob-backend
```

*Note: The Docker build uses a multi-stage process for minimal image sizes and incorporates `dumb-init` for proper process signal handling.*

---

## ⚙️ Environment Variables

Configure your `.env` based on `.env.example`. Key variables include:

| Variable | Description | Default |
|----------|-------------|---------|
| `NODE_ENV` | Application environment (`development`/`production`) | `development` |
| `PORT` | Port for the backend server | `3000` |
| `FIREBASE_PROJECT_ID` | Your Firebase Project ID | - |
| `FIREBASE_PRIVATE_KEY` | Service Account Private Key | - |
| `JWT_SECRET` | Secret key for JWT signatures | - |
| `CORS_ORIGINS` | Allowed CORS origins for security | `http://localhost:3000` |
| `MAX_FILE_SIZE_MB` | File size limit for project uploads | `50` |

---

## 📡 API Endpoints Overview

Here is a summary of the primary REST API endpoints available:

| Endpoint | Method | Description | Auth Required |
|----------|--------|-------------|---------------|
| `/api/v1/health` | `GET` | Health check for monitoring | No |
| `/api/v1/auth/login` | `POST` | Authenticate user | No |
| `/api/v1/projects` | `GET` | List all `.pmob` projects for user | Yes |
| `/api/v1/projects/:id` | `GET` | Retrieve a specific project | Yes |
| `/api/v1/projects` | `POST` | Create a new project | Yes |
| `/api/v1/projects/:id` | `PUT` | Update a project / Save state | Yes |
| `/api/v1/assets` | `POST` | Upload assets (images, fonts, etc.) | Yes |
| `/api/v1/plugins` | `GET` | List available studio plugins | Yes |

---

## 🧩 Plugin System Overview

The CANVA MOB editor is built to be extended. Inspired by modern application ecosystems like Figma and Obsidian, our sandboxed plugin system allows community and enterprise developers to build native-feeling extensions.

**How it works:**
- Plugins are written in plain JavaScript/TypeScript.
- They run within a secure, sandboxed `iframe` / Web Worker environment.
- The editor exposes an Event-Driven API allowing plugins to mutate the canvas, append UI panels, and register new toolsets.

*Documentation for building plugins can be found in `docs/PLUGINS.md`.*

---

## 🔄 CI/CD & GitHub Actions

We recommend utilizing GitHub actions to lint, test, and build CANVA MOB. Basic workflows will test compatibility and enforce code styling.
For automated deployments, ensure `FIREBASE_TOKEN` is mapped in your repository secrets to allow Firebase CLI deployments.

---

## 🤝 Contributing

We welcome contributions from the community!

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📝 License

Distributed under the MIT License. See `LICENSE` for more information.

---
*Built with ❤️ for visual creators and developers.*
