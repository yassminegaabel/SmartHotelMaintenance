# Smart Hotel Maintenance

Plateforme de GMAO hôtelière : interface Web Angular, application mobile Flutter, API FastAPI et PostgreSQL.

## Structure

- `backend/` — API FastAPI et accès aux données SQLAlchemy
- `frontend/` — application Web Angular et première maquette de dashboard
- `mobile/` — application Flutter avec un premier accueil technicien
- `design/smart_hotel_maintenance_design_system.md` — tokens et règles visuelles Stitch
- `docker-compose.yml` — API et base PostgreSQL pour le développement local

## Démarrer l’API en local

```powershell
cd backend
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
Copy-Item .env.example .env
uvicorn app.main:app --reload
```

L’API expose `GET /api/v1/health`. La documentation interactive est disponible sur `/docs`.

## Démarrer l’application Web

```powershell
cd frontend
npm install
npm start
```

L’application de démonstration est disponible à l’adresse affichée par Angular CLI, généralement `http://localhost:4200`.

## Démarrer l’application mobile

```powershell
cd mobile
flutter create --platforms=android .
flutter pub get
flutter run
```

Choisir un émulateur Android ou un appareil connecté. Android est la cible prioritaire du PFE.

## Démarrer avec PostgreSQL via Docker

```powershell
docker compose up --build
```

Docker doit être installé pour utiliser cette option. Pour une première prise en main sans Docker, installe PostgreSQL localement et configure `DATABASE_URL` dans `backend/.env`.

## Premier incrément

Le premier incrément met en place la structure du dépôt, la configuration FastAPI, la connexion SQLAlchemy, un endpoint de santé, le dashboard Web Stitch et l’accueil technicien mobile avec données d’exemple. Les maquettes HTML Stitch brutes sont conservées localement dans `design/stitch-reference/` ; le dépôt suit seulement leur système de design. Les modules métier et la connexion réelle à l’API seront ajoutés ensuite par sprint.
