# 🗄️ PawsitiveCare — Database Documentation (`pawsitivecare`)

This folder contains the relational MySQL database schema and initial seed data for **PawsitiveCare** (`schema.sql`).

---

## 📋 Overview

The `pawsitivecare` database is designed in **Third Normal Form (3NF)** to store user accounts, rescued animal records, emergency rescue reports, monthly sponsorship plans, and virtual adoption transactions with full referential integrity.

---

## 🧩 Tables & Schema Structure

| Table Name | Primary Key | Foreign Keys | Purpose |
| :--- | :--- | :--- | :--- |
| **`users`** | `user_id` | — | Stores registered **Adopters** and **Rescuer / Shelter Partners** with hashed passwords, contact details, role (`adopter` or `rescuer`), and optional organization names. |
| **`animals`** | `animal_id` | — | Tracks rescued animals under sanctuary or foster care, including species, breed, age, sex, rescue location, medical history, status, monthly care goal, and current funded support. |
| **`rescue_reports`** | `report_id` | `reporter_user_id` $\rightarrow$ `users(user_id)` | Logs emergency animal rescue incidents submitted by citizens along with species, count, urgency (`Low`, `Medium`, `High`, `Critical`), landmark location, assigned rescue team, and live status. |
| **`sponsorship_plans`** | `plan_id` | — | Defines the three standard monthly care tiers (*Basic Care Support*, *Nutrition & Wellness Support*, and *Extended Medical Care*). |
| **`virtual_adoptions`** | `adoption_id` | `animal_id` $\rightarrow$ `animals(animal_id)`<br>`supporter_user_id` $\rightarrow$ `users(user_id)`<br>`plan_id` $\rightarrow$ `sponsorship_plans(plan_id)` | Records virtual adoption sponsorships, links supporters to specific animals and plans, and stores unique printable certificate IDs (`CERT-PAW-...`). |

---

## 🔗 Entity Relationships

* **One-to-Many (`users` $\rightarrow$ `rescue_reports`):** A registered user can submit multiple rescue reports (`reporter_user_id` is nullable so anonymous/guest citizens can also submit emergency reports).
* **One-to-Many (`users` $\rightarrow$ `virtual_adoptions`):** A registered supporter can virtually adopt and sponsor multiple animals.
* **One-to-Many (`animals` $\rightarrow$ `virtual_adoptions`):** An animal in sanctuary care can receive monthly sponsorships from multiple virtual guardians.
* **One-to-Many (`sponsorship_plans` $\rightarrow$ `virtual_adoptions`):** Each sponsorship plan tier can be selected across many virtual adoption records.

---

## 🌱 Included Seed Data (`schema.sql`)

Running `schema.sql` automatically populates initial sample records so the application works immediately after setup:
* **3 Rescued Animals:** `Sheru` (`PAW-2024-001`), `Billi` (`PAW-2024-002`), and `Tara` (`PAW-2024-003`).
* **2 Sample Rescue Reports:** `REP-9082` (High urgency dog rescue in Kochi) and `REP-9083` (Critical urgency puppy litter in Noida).
* **3 Sponsorship Plans:** *Basic Care Support* (`₹500/mo`), *Nutrition & Wellness Support* (`₹1,200/mo`), and *Extended Medical Care* (`₹2,500/mo`).

---
