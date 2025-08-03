#!/bin/bash
# init_norvel.sh – lager hele prosjektet med en eneste kommando

if [ "$1" != "--no-pull" ]; then
  git pull --ff-only origin main || exit 1
fi

rm -rf public src backend docker db
echo "* oppretter mapper..."
mkdir -p public/media/{product_images,logos} backend/server/src models

echo "* skriver alle filer..."
cat > public/index.html << 'EOF'
<!DOCTYPE html>
<html><head><meta charset="utf-8"><title>Norvel</title></head>
<body><div id="root"></div><script src="./bundle.js"></script></body></html>
EOF

cat > public/media/.gitkeep << 'EOF'
 <empty-file>
EOF

cat > src/App.jsx << 'EOF'
import React from 'react';
import { BrowserRouter as Router, Routes, Route } from 'react-router-dom';
import Katalog from './pages/Katalog';

export default function App() {
  return (
    <Router>
      <Routes>
        <Route path="/" element={<Katalog />} />
      </Routes>
    </Router>
  );
}
EOF

cat > src/index.jsx << 'EOF'
import React from 'react';
import ReactDOM from 'react-dom';
import App from 'App';

ReactDOM.render(<App />, document.getElementById('root'));
EOF

cat > src/pages/Katalog.jsx << 'EOF'
import React from 'react';

export default function Katalog() {
  return <h1>Velkommen til Norvel</h1>;
}
EOF

cat > src/setupTests.js << 'EOF'
// Jest React Testing Library setup
EOF

cat > src/env-config.js << 'EOF'
// Konfigurasjon etter miljø
EOF

cat > backend/server/src/app.js << 'EOF'
import express from 'express';
import katalogRouter from './routes/katalog.js';

const app = express();
app.use(express.json());
app.use('/katalog', katalogRouter);

export default app;
EOF

cat > backend/server/src/routes/katalog.js << 'EOF'
import { Router } from 'express';
const router = new Router();

router.get('/', (req, res) => {
  res.json({ message: 'Liste produkter' });
});

export default router;
EOF

cat > backend/server/src/dbConnect.js << 'EOF'
import { Sequelize } from 'sequelize';
const sequelize = new Sequelize(process.env.DB_URL);
export default sequelize;
EOF

cat > models/index.js << 'EOF'
// Samler opp alle modeller
EOF

cat > docker/docker-compose.yml << 'EOF'
version: '3'
services:
  web:
    build: .
    ports:
      - "8080:80"
EOF

cat > package.json << 'EOF'
{
  "name": "norvel-fullstack",
  "scripts": {
    "start": "cd backend/server && node app.js",
    "build": "cd src && vite build"
  }
}
EOF

echo "* Ferdig med å skrive filene"

echo "* kjører npm install, yarn*, osv."
# (valgfritt) npm install

echo "* opprett en zip‑fil 'norvel-site.zip'"
cd ..
zip -r norvel-site.zip norvel
echo "* Zip‑filen 'norvel-site.zip' er klar!"
