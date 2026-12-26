# Autonomous AI Video Content Agency

A fully autonomous system for managing short-form video channels.

## Quick Start
1. Run `setup.ps1` (or `setup.bat`) to install dependencies and initialize the database.
2. Run `start.bat` to launch the application servers.
3. Access the dashboard at `http://localhost:3000`.
4. Access the backend API at `http://localhost:8000`.

## Features
- Full Autopilot Mode (autonomous content creation)
- Multi-channel management
- 3 automation modes: Manual, Semi-Automatic, Full Autopilot
- 35+ specialized AI agents
- Built-in cost management and budget enforcement

## Project Structure
- `backend/`: FastAPI application, database models, AI agents, provider adapters.
- `frontend/`: Next.js dashboard, UI components.
- `scripts/`: Deployment and automation helper scripts.
