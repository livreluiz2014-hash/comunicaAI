#!/bin/bash

echo "Criando estrutura do Comunica AÍ..."

mkdir -p frontend/src/components
mkdir -p frontend/src/pages
mkdir -p frontend/src/styles
mkdir -p frontend/src/services
mkdir -p frontend/src/store
mkdir -p frontend/src/presets
mkdir -p frontend/public/logos
mkdir -p frontend/public/templates

mkdir -p backend/src/routes
mkdir -p backend/src/services
mkdir -p backend/database/migrations

mkdir -p docs

cat > README.md << 'EOF'
# Comunica AÍ

Plataforma de geração, edição e evolução de comunicados com IA.

## Funcionalidades

- Geração de WhatsApp
- Geração de E-mail
- Geração de Cards
- Geração de Vídeos
- Editor visual
- Biblioteca de estilos
- Base de conhecimento
EOF

cat > .gitignore << 'EOF'
node_modules
dist
.env
.env.local
.cache
.vscode
.DS_Store
EOF

cat > frontend/package.json << 'EOF'
{
  "name": "comunica-ai",
  "private": true,
  "version": "0.1.0",
  "type": "module",
  "scripts": {
    "dev": "vite",
    "build": "vite build",
    "preview": "vite preview"
  }
}
EOF

cat > frontend/src/main.jsx << 'EOF'
import React from "react";
import ReactDOM from "react-dom/client";
import App from "./App.jsx";

ReactDOM.createRoot(document.getElementById("root")).render(
  <React.StrictMode>
    <App />
  </React.StrictMode>
);
EOF

cat > frontend/src/App.jsx << 'EOF'
export default function App() {
  return (
    <div>
      <h1>Comunica AÍ</h1>
      <p>MVP em construção</p>
    </div>
  );
}
EOF

cat > backend/src/index.js << 'EOF'
export default {
  async fetch(request) {
    return new Response(
      JSON.stringify({
        status: "ok",
        app: "Comunica AÍ"
      }),
      {
        headers: {
          "content-type": "application/json"
        }
      }
    );
  }
};
EOF

echo "Estrutura criada com sucesso."