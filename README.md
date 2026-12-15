# 🐾 PawsitiveCare — Animal Rescue, Virtual Adoption & Sponsorship System

**Every Paw Deserves Care. Connecting Citizens, Rescuers & Virtual Guardians.**

A full-stack web application connecting citizens who spot injured or stray animals with local rescue teams and foster shelters, while enabling supporters to fund ongoing medical care and nutrition through transparent monthly virtual adoptions.

![React 18](https://img.shields.io/badge/React-18-61DAFB?style=for-the-badge&logo=react&logoColor=black)
![Node.js](https://img.shields.io/badge/Node.js-Express-339933?style=for-the-badge&logo=nodedotjs&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-3.0-06B6D4?style=for-the-badge&logo=tailwindcss&logoColor=white)
![REST API](https://img.shields.io/badge/REST_API-JSON-2D6A4F?style=for-the-badge)
![Bcrypt Security](https://img.shields.io/badge/Bcrypt-Password_Security-1B4332?style=for-the-badge)
![HTML5 & CSS3](https://img.shields.io/badge/HTML5_%26_CSS3-Responsive-F48C42?style=for-the-badge)

---

## 📑 Table of Contents
* [About the Project](#-about-the-project)
* [Key Features](#-key-features)
  * [Emergency Rescue Reporting](#-emergency-rescue-reporting)
  * [Adopter & Supporter Portal](#-adopter--supporter-portal)
  * [Rescue Field Desk](#-rescue-field-desk)
  * [Security & Data Management](#-security--data-management)
* [Rescue & Adoption Workflow](#-rescue--adoption-workflow)
* [System Architecture & Tech Stack](#-system-architecture--tech-stack)
* [Technology Stack](#-technology-stack)
* [Application Architecture](#-application-architecture)
* [Getting Started](#-getting-started)
  * [Prerequisites](#-prerequisites)
  * [1️⃣ Create & Seed the Database](#1️⃣-create--seed-the-database)
  * [2️⃣ Clone & Configure the Backend](#2️⃣-clone--configure-the-backend)
  * [3️⃣ Launch the Frontend](#3️⃣-launch-the-frontend)
* [System Diagrams](#-system-diagrams)
* [Database Management](#-database-management)
* [Future Enhancements](#-future-enhancements)
* [Social Impact](#-social-impact)
* [Author & Contributions](#-author--contributions)

---

## 🌍 About the Project

Stray and injured animals often face delayed emergency response due to fragmented reporting, while partner shelters rely on consistent, transparent funding for surgeries, vaccinations, and daily nutrition. **PawsitiveCare** is a web-based animal rescue and virtual adoption platform built with React 18, Node.js, Express, and MySQL. It connects spotters, rescue teams, and animal lovers in one unified system—allowing citizens to report emergencies in real time, rescuers to coordinate field triage, and supporters to sponsor rescued animals with printable digital certificates.

### 🎯 Our Mission

> Turn compassion into organized rescue action and transparent medical care for every stray animal in need.

---

## ✨ Key Features

### 🚨 Emergency Rescue Reporting
* Submit incident reports with reporter contact details, species, animal count, and landmark location.
* Classify emergency severity (`Low`, `Medium`, `High`, `Critical`) and describe visible wounds or hazards.
* Instant tracking ID generation (`REP-XXXX`) for live status monitoring.

### 💚 Adopter & Supporter Portal
* Adopter registration and secure session login.
* Browse rescued animals under sanctuary or foster care and filter by species (`Dog`, `Cat`, `Cow / Cattle`) or search by name and rescue location.
* View real-time medical history and monthly funding progress bars.
* Sponsor animals through three monthly care tiers (*Basic Care Support*, *Nutrition & Wellness Support*, and *Extended Medical Care*).
* Generate and print personalized **Certificates of Compassion** (`CERT-PAW-XXXX`).

### 🚑 Rescue Field Desk
* Rescuer and shelter partner registration with organization details.
* View all incoming emergency rescue reports with reporter contact details and urgency tags.
* Update live field triage statuses (`Reported`, `Rescue Assigned`, `Under Treatment`, `In foster care`, `Closed`).

### 🔐 Security and Data Management
* `bcryptjs` password hashing for user account protection.
* Role-based dashboards separating **Adopter** and **Rescuer** workflows.
* Persistent relational storage using MySQL (`pawsitivecare`).
* Graceful offline demo fallback when the frontend is opened without a running local server.

---

## 🔄 Rescue & Adoption Workflow

![Reported](https://img.shields.io/badge/1._Reported-DC2626?style=for-the-badge) ➜ ![Rescue Assigned](https://img.shields.io/badge/2._Rescue_Assigned-F48C42?style=for-the-badge) ➜ ![Under Treatment](https://img.shields.io/badge/3._Under_Treatment-2D6A4F?style=for-the-badge) ➜ ![Virtual Adoption](https://img.shields.io/badge/4._Virtual_Adoption-1B4332?style=for-the-badge)

* **REPORTED:** A citizen submits an emergency report with location and condition details.
* **RESCUE ASSIGNED:** A partner rescue team accepts the case and dispatches a field unit.
* **UNDER TREATMENT:** The rescued animal receives clinical care, vaccinations, or surgery at the sanctuary.
* **IN FOSTER CARE / VIRTUAL ADOPTION:** Supporters sponsor monthly food and medical care and receive an instant certificate.
* **CLOSED:** The rescue operation has been completed and documented.

---

## 📊 System Architecture & Tech Stack

```text
+-------------------------------------------------------+
|                Presentation / Web Layer               |
|     (React 18, Tailwind CSS, Lucide Icons, HTML5)     |
+-------------------------------------------------------+
                           |
                           ▼  REST API (JSON / HTTP)
+-------------------------------------------------------+
|                 Business Logic Layer                  |
|    (Node.js, Express Routes, Bcrypt, Validation)      |
+-------------------------------------------------------+
                           |
                           ▼  Connection Pool (mysql2)
+-------------------------------------------------------+
|                   Relational Database                 |
|           (MySQL 8.0: pawsitivecare Schema)           |
+-------------------------------------------------------+
```

## 🛠️ Technology Stack

| Technology | Purpose |
| :--- | :--- |
| **HTML5 & Tailwind CSS** | Responsive user interface, custom earth-tone styling, and print-ready certificate layout |
| **React 18** | Component-based frontend state management, filtering, modals, and role-based routing |
| **Node.js & Express** | Backend runtime and RESTful API server (`backend/server.js`) |
| **MySQL 8.0+** | Persistent relational database (`database/schema.sql`) |
| **`mysql2`** | Promise-based MySQL connection pooling and parameterized SQL queries |
| **`bcryptjs`** | Secure password hashing for user authentication |
| **`dotenv` & `cors`** | Environment variable management and cross-origin API communication |

## 🏗️ Application Architecture
PawsitiveCare uses a clean three-tier web application architecture:

**Presentation Layer (frontend/index.html):** Built with React 18 and Tailwind CSS to deliver responsive views for rescue reporting, sanctuary browsing, role-based dashboards, and printable adoption certificates.

**Application & API Layer (backend/server.js):** Node.js and Express expose REST endpoints (/api/auth, /api/animals, /api/reports, /api/plans, /api/adoptions) with input validation and password hashing.

**Database Layer (database/schema.sql):** MySQL stores user accounts, rescued animal records, emergency reports, sponsorship plans, and virtual adoption certificates across 5 normalized tables.

## 💚 Social Impact
PawsitiveCare demonstrates how accessible web technology can coordinate community-driven animal welfare. By connecting everyday citizens with rapid-response rescue teams and transparent virtual sponsorship, the platform helps reduce rescue delays and ensures rescued animals receive sustained medical and nutritional care.

## 🐾 PawsitiveCare — Every Paw Deserves Care. Connecting Citizens, Rescuers & Guardians.
Compassion. Transparency. Care.
