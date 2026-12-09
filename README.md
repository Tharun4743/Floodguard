# Floodguard — React + Express + PostgreSQL + Supabase Flood Monitoring

[![React](https://img.shields.io/badge/Frontend-React_19_%2B_Leaflet_%2B_Recharts-61DAFB?style=flat-square&logo=react&logoColor=black)](https://react.dev/)
[![Express](https://img.shields.io/badge/Backend-Express_%2B_Socket.IO-000000?style=flat-square&logo=express&logoColor=white)](https://expressjs.com/)
[![Supabase](https://img.shields.io/badge/Database-PostgreSQL_%2B_Supabase-3ECF8E?style=flat-square&logo=supabase&logoColor=white)](https://supabase.com/)

A real-time flood monitoring and alerting web platform built with a **Node.js / Express + PostgreSQL (`pg`) + Socket.IO** backend (`backend/`) and a **React 19 + Vite + TypeScript + Tailwind + Leaflet + Recharts + Supabase** frontend (`frontend/`).

---

## ⚙️ Technical Approach & System Architecture

```mermaid
graph TD
    FE["React 19 + Leaflet + Recharts (frontend/)"] --> BE["Express + Socket.IO (backend/)"]
    BE --> PG[("PostgreSQL (pg) + Supabase")]
```

---

## 🔒 License

Governed by [LICENSE.md](LICENSE.md). • [Technical Report](REPORT.pdf)
