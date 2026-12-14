# 🐾 PawsitiveCare — Animal Rescue, Virtual Adoption & Sponsorship Platform
**Every Paw Deserves a Second Chance.**

A web application connecting citizens who spot injured or stray animals with rescue organizations and virtual adopters to coordinate rescues, track care progress, and sponsor animal recovery.

![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white)
![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-38B2AC?style=for-the-badge&logo=tailwind-css&logoColor=white)
![React 18](https://img.shields.io/badge/React_18-20232A?style=for-the-badge&logo=react&logoColor=61DAFB)
![JavaScript](https://img.shields.io/badge/JavaScript_ES6+-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)
![Status](https://img.shields.io/badge/Status-Frontend_MVP_/_DB_In_Progress-F48C42?style=for-the-badge)

---

## 📑 Table of Contents
* [About the Project](#about-the-project)
* [Key Features](#key-features)
* [Rescue & Sponsorship Workflows](#rescue--sponsorship-workflows)
* [System Architecture & Tech Stack](#system-architecture--tech-stack)
* [Repository Structure](#repository-structure)
* [Getting Started](#getting-started)
* [Current Progress & Future Enhancements](#current-progress--future-enhancements)

---

## 🌍 About the Project
Stray and injured animals often need immediate reporting, coordinated field rescue, medical treatment, and ongoing care support. **PawsitiveCare** is designed as a social-impact platform that helps spotters report animals in distress, lets rescue volunteers manage incident statuses, and allows supporters to virtually adopt and sponsor sanctuary animals.

> **Transparency Notice:** Virtual adoption denotes compassionate financial sponsorship for medical care, nutrition, and shelter. It does not transfer legal ownership or physical custody.

---

## ✨ Key Features
### 🚨 Report an Animal
* Submit incident reports with species, animal count, urgency level (`Low`, `Medium`, `High`, `Critical`), location landmarks, and visible condition notes.
* Pre-fills reporter name and phone number when signed in.

### 💛 Adopt & Sponsor
* Filter sanctuary animals by species (`Dog`, `Cat`, `Cow / Bull`) and search by name or rescue location.
* View medical histories, rescue stories, and care funding progress bars.
* Choose a monthly care tier (`Basic Care Support — ₹500/mo`, `Nutrition & Wellness Support — ₹1,200/mo`, `Extended Medical Care — ₹2,500/mo`) and generate a printable **Certificate of Compassion**.

### 📊 Role-Based Dashboards
* **Adopter / Supporter Dashboard:** View submitted rescue reports and open/print virtual adoption certificates.
* **Rescue Field Desk (Rescuer View):** Review incoming rescue reports and update incident status (`Reported` → `Rescue Assigned` → `Under Treatment` → `In Foster Care` → `Closed`).

---

## 🔄 Rescue & Sponsorship Workflows

### Rescue Workflow
`Reported` ➜ `Rescue Assigned` ➜ `Under Treatment` ➜ `In Foster Care` ➜ `Closed`

* **Reported:** A citizen logs an injured or stray animal sighting.
* **Rescue Assigned:** A rescue volunteer or team is assigned to respond.
* **Under Treatment / In Foster Care:** Medical care or foster recovery is underway.
* **Closed:** The incident or care case is resolved.

### Virtual Adoption Workflow
`Browse Animals` ➜ `Select Support Tier` ➜ `Confirm Sponsorship` ➜ `Print / Save Certificate`

---

## 📊 System Architecture & Tech Stack

```text
+-------------------------------------------------------+
|              Presentation / UI Layer                  |
|      (React 18 via Babel, Tailwind CSS, Lucide)       |
+-------------------------------------------------------+
                            |
                            ▼
+-------------------------------------------------------+
|            Client State & Workflow Layer              |
|    (React Hooks, Search/Filter, Certificate Modal)    |
+-------------------------------------------------------+
                            |
                            ▼
+-------------------------------------------------------+
|       Planned Backend & Persistence Layer (WIP)       |
|   (Database Schema, API Endpoints, Persistent State)  |
+-------------------------------------------------------+
```

| Layer / Component | Current Implementation | Planned / In Progress |
| :--- | :--- | :--- |
| **Frontend UI** | React 18 (CDN + Babel), Tailwind CSS, Lucide Icons | Component modularization & backend API wiring |
| **Data & State** | Local React state with seed data (`INITIAL_ANIMALS`, `INITIAL_RESCUE_REPORTS`) | Persistent database storage |
| **System Design** | DFD Levels 0–2, Use Case, Class & Sequence diagrams | Alignment with final database schema |
