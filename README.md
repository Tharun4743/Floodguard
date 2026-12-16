<div align="center">

# 🌊 AI FloodGuard

**Autonomous flood early warning & emergency evacuation decision platform with multi-agent AI and hydrological telemetry.**

[![React](https://img.shields.io/badge/Frontend-React_19_%2B_TypeScript-61DAFB?style=flat-square&logo=react&logoColor=black)](https://react.dev/)
[![Express](https://img.shields.io/badge/Backend-Express_%2B_Socket.IO-000000?style=flat-square&logo=express&logoColor=white)](https://expressjs.com/)
[![PostgreSQL](https://img.shields.io/badge/Database-PostgreSQL_%2B_Supabase-3ECF8E?style=flat-square&logo=supabase&logoColor=white)](https://supabase.com/)
[![Leaflet](https://img.shields.io/badge/GIS-Leaflet_%2B_Recharts-199900?style=flat-square&logo=leaflet&logoColor=white)](https://leafletjs.com/)
[![License](https://img.shields.io/badge/License-Proprietary-DC2626?style=flat-square)](LICENSE.md)

[Technical Report](REPORT.pdf) • [Proprietary License](LICENSE.md)

</div>

---

## 🖼️ Visual Preview & System Architecture

> **Architecture Note:** No static UI screenshots are bundled in the repository; the platform's end-to-end multi-agent telemetry, GIS mapping, and human-in-the-loop (HITL) alert pipeline is documented below and detailed in [REPORT.pdf](REPORT.pdf).

```mermaid
flowchart LR
    subgraph Client["Frontend Command Center (React 19 + TypeScript + Vite)"]
        UI["GIS Map (Leaflet) & Telemetry Charts (Recharts)"]
        Dash["Alerts, Evacuation Shelters, Rescue Queue & Live Chat"]
    end

    subgraph Server["Backend API & Real-Time Engine (Express + Socket.IO)"]
        API["REST API & RBAC Auth (JWT + bcryptjs)"]
        Sim["IoT Telemetry Swarm Simulator (10s / 30s Ticks)"]
        Agents["Multi-Agent Pipeline: Hydrological → Inundation → Routing → Multilingual Alert"]
    end

    subgraph External["Data & Weather Layer"]
        PG[("PostgreSQL (pg) + Supabase")]
        WX["OpenWeatherMap / Open-Meteo APIs"]
    end

    UI <-->|"Socket.IO Events (sensor_update, alert:new, prediction_update, new_message)"| API
    Dash <-->|"Axios REST + JWT"| API
    Sim --> Agents
    Agents <--> WX
    API <--> PG
    Sim <--> PG
```

---

## Existing Solutions & Critical Gaps

- **Isolated Threshold Alerts:** Conventional flood warning tools trigger static single-sensor alarms without correlating live rainfall, multi-hour weather forecasts, and historical river-level baselines.
- **No Evacuation & Inundation Context:** Basic telemetry dashboards show raw water levels but fail to map flooded sectors or compute safe evacuation routes to open shelters.
- **Unverified or Single-Language Broadcasts:** Automated alerts often lack human-in-the-loop (HITL) verification and multilingual delivery, delaying actionable warnings for diverse local populations.
- **Fragmented Response Coordination:** Rescue dispatch, shelter capacity tracking, and responder communication frequently live in separate tools rather than a unified real-time command center.

---

## Proposed Solution

**AI FloodGuard** unifies IoT hydrological telemetry, live weather ingestion, a four-agent AI decision pipeline, and real-time GIS emergency coordination into a single platform:
- **Multi-Agent Risk & Routing Engine:** Combines `HydrologicalAgent`, `InundationAgent`, `RoutingAgent`, and `MultilingualAlertAgent` to score flood probability, classify severity (`LOW` to `CRITICAL`), model inundated zones, and generate safe evacuation polylines.
- **Human-in-the-Loop Multilingual Alerting:** Generates emergency alerts in English, Tamil, and Hindi in a `pending_approval` state so authorized administrators can review and approve broadcasts before they are pushed over Socket.IO.
- **Unified Command Center:** Streams live `sensor_update`, `alert:new`, `prediction_update`, and `new_message` events to a React + Leaflet GIS interface with rescue request queuing, shelter occupancy tracking, and role-based access control (`admin`, `coordinator`, `resident`).

---

## Technical Approach & System Architecture

The backend runs an Express 4 + Socket.IO 4 server backed by PostgreSQL (`pg`) and Supabase, executing periodic IoT telemetry ticks (10s / 30s) that feed the four-agent pipeline and persist state in `activity_logs` and domain tables. Live weather and forecasts are fetched from OpenWeatherMap with automatic fallback to Open-Meteo.

``mermaid
flowchart TD
    S["IoT Telemetry Swarm (10s / 30s Ticks)"] --> H["HydrologicalAgent (Water Level + Weather + History)"]
    WX["OpenWeatherMap / Open-Meteo APIs"] --> H
    H --> I["InundationAgent (Risk Classification: LOW to CRITICAL)"]
    I --> R["RoutingAgent (Safe Evacuation Polylines & Shelters)"]
    I --> M["MultilingualAlertAgent (EN / TA / HI Drafts)"]
    M --> HITL["Admin HITL Gate (pending_approval -> approved)"]
    HITL -->|"Socket.IO (alert:new, prediction_update)"| UI["React 19 + Leaflet GIS Command Center"]
    S -->|"Socket.IO (sensor_update)"| UI
    UI <-->|"REST + JWT RBAC"| API["Express 4 API & PostgreSQL / Supabase"]
``

---

## Impact

- **Faster, Grounded Early Warnings:** Fuses real-time water-level telemetry with live and forecasted rainfall to surface actionable flood risk classifications before critical thresholds are breached.
- **Safer, Accessible Evacuations:** Pairs dynamic inundation modeling with shelter capacity tracking and multilingual (English, Tamil, Hindi) HITL-verified alerts.
- **Coordinated Emergency Response:** Consolidates GIS situational awareness, prioritized rescue dispatch, and multi-role live chat into one auditable real-time system.

---
## ✨ Key Features

- **Multi-Agent Flood Intelligence Pipeline:** Coordinates four specialized backend agents (`HydrologicalAgent`, `InundationAgent`, `RoutingAgent`, and `MultilingualAlertAgent`) to score flood probability from sensor water levels, live rainfall, forecasts, and historical averages, classify risk (`LOW` to `CRITICAL`), simulate flooded sectors, and generate safe evacuation polylines.
- **Real-Time IoT Telemetry & Live GIS Map:** Streams live water-level readings (`sensor_update`), critical threshold warnings (`alert:new`), and risk recalculations (`prediction_update`) over Socket.IO onto an interactive Leaflet map paired with Recharts water-level trends.
- **Human-in-the-Loop (HITL) Multilingual Alert Gate:** Synthesizes emergency flood alerts in English, Tamil, and Hindi in a `pending_approval` state, enabling authorized administrators to approve or reject alerts before public Socket.IO broadcast.
- **Resilient Live Weather & Forecast Ingestion:** Retrieves current meteorological metrics and multi-hour forecasts from OpenWeatherMap with automatic fallback to Open-Meteo and persistent logging in PostgreSQL.
- **Rescue Dispatch, Shelter Capacity & Coordination Chat:** Manages prioritized citizen rescue requests with responder assignment, safe-zone shelter occupancy tracking (auto-toggling `open`/`full` states), and real-time multi-role Socket.IO coordination messaging.
- **Role-Based Access Control & Audit Logging:** Enforces JWT-protected routes across `admin`, `coordinator`, and `resident` roles while recording operational actions in PostgreSQL `activity_logs`.

---

## 🛠️ Tech Stack

| Layer | Technologies |
| :--- | :--- |
| **Frontend** | React 19, TypeScript, Vite 8, Tailwind CSS 4, React Router 7 |
| **Mapping & Visualization** | Leaflet, Recharts, Lucide React |
| **Backend & Real-Time** | Node.js, Express 4, Socket.IO 4, Helmet, CORS, Express Validator |
| **Database & Cloud** | PostgreSQL (`pg`), Supabase (`@supabase/supabase-js`, `@supabase/ssr`) |
| **Authentication & Security** | JSON Web Tokens (`jsonwebtoken`), `bcryptjs`, Role-Based Middleware |
| **External Integrations** | Axios, OpenWeatherMap API, Open-Meteo API |

---

## 👨‍💻 Author & Links

<table border="0" itemscope itemtype="https://schema.org/Person">
  <tr>
    <td width="130" align="center" valign="middle">
      <img src="https://github.com/Tharun4743.png" width="105" style="border-radius: 6px;" alt="Tharunkumar K — Full Stack Developer & AI Systems Engineer at V.S.B. Engineering College" title="Tharunkumar K — V.S.B. Engineering College (VSBEC)" itemprop="image" />
    </td>
    <td>
      <h3 itemprop="name">Tharunkumar K</h3>
      <p>
        <b itemprop="jobTitle">Full-Stack Systems Engineer &amp; AI/ML Developer</b> | <b>V.S.B. Engineering College (VSBEC)</b><br/>
        🎓 <b>B.Tech in Information Technology</b> — <b>V.S.B. Engineering College, Karur</b> (Batch 2024–2028)<br/>
        💼 <b>Full-Stack Engineering Intern</b> — <b>Neura Global</b> (Certificate ID: <code>NG/SIP/2026/015</code>) · <b>Software Intern</b> — <b>Infosys Springboard</b><br/>
        🏆 <b>1st Place Winner</b> — <b>Code Thugs 2K26</b> | 🥉 <b>3rd Prize</b> — <b>Neural Minds AI/ML Hackathon</b><br/>
        🇮🇳 <b>National Finalist</b> — <b>Odoo × NMIT 2026 &amp; India Innovates 2026</b> | 🚀 <b>SIH 2025 &amp; 2026 Top 50 Nominee</b>
      </p>
      <p>
        🚀 <b>Flagship Engineering Systems:</b><br/>
        • ⚡ <b>GOAT Code Editor (GOAT-CE)</b> — Real-Time Collaborative Web IDE, WebRTC Voice Mesh &amp; AI &nbsp;<a href="https://github.com/Tharun4743/GOAT-CE"><img src="https://img.shields.io/badge/Code-181717?style=flat-square&logo=github&logoColor=white" alt="Code" /></a>&nbsp;<a href="https://goatcode-editor.onrender.com"><img src="https://img.shields.io/badge/Live_Demo-10B981?style=flat-square&logo=vercel&logoColor=white" alt="Live Demo" /></a><br/>
        • 🏛️ <b>VSBEC IT Vault (TaskManager)</b> — Institutional Task Governance, Coding Sandbox &amp; LeetCode/GitHub Sync &nbsp;<a href="https://github.com/Tharun4743/taskmanager"><img src="https://img.shields.io/badge/Code-181717?style=flat-square&logo=github&logoColor=white" alt="Code" /></a>&nbsp;<a href="https://taskmanagervsbec.vercel.app/"><img src="https://img.shields.io/badge/Live_Demo-10B981?style=flat-square&logo=vercel&logoColor=white" alt="Live Demo" /></a><br/>
        <a href="https://tharunkumark4743.netlify.app/"><img src="https://img.shields.io/badge/Portfolio-0284c7?style=flat-square&logo=googlechrome&logoColor=white" alt="Portfolio" /></a>&nbsp;
        <a href="https://github.com/Tharun4743"><img src="https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white" alt="GitHub" /></a>&nbsp;
        <a href="https://www.linkedin.com/in/tharunkumark4743"><img src="https://img.shields.io/badge/LinkedIn-0A66C2?style=flat-square&logo=linkedin&logoColor=white" alt="LinkedIn" /></a>&nbsp;
        <a href="https://leetcode.com/u/Tharunkumar__K/"><img src="https://img.shields.io/badge/LeetCode-FFA116?style=flat-square&logo=leetcode&logoColor=white" alt="LeetCode" /></a>&nbsp;
        <a href="mailto:tharunkumark42007@gmail.com"><img src="https://img.shields.io/badge/Email-EA4335?style=flat-square&logo=gmail&logoColor=white" alt="Email" /></a>
      </p>
    </td>
  </tr>
</table>

---

## 🔒 License

Copyright &copy; 2024–2026 **Tharunkumar K**. All Rights Reserved.  
This repository is governed by a strict proprietary license. See [LICENSE.md](LICENSE.md) for full terms and authorization requirements.

<!--
SEO & Recruiter Metadata:
Project: Floodguard (AI FloodGuard)
Author: Tharunkumar K (Tharun4743) — B.Tech IT, V.S.B. Engineering College (VSBEC), Karur
Role: Full-Stack Systems Engineer & AI/ML Developer
Domain: Autonomous Flood Early Warning, Hydrological Telemetry, Multi-Agent AI, Emergency Evacuation Decision Platform
Keywords: React 19, TypeScript, Vite, Tailwind CSS, Express.js, Socket.IO, PostgreSQL, Supabase, Leaflet GIS, Recharts, Multi-Agent Systems, HITL Alerting, IoT Telemetry, JWT RBAC, OpenWeatherMap, Open-Meteo
-->