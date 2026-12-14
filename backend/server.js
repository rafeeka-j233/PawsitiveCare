require('dotenv').config();
const express = require('express');
const mysql = require('mysql2/promise');
const cors = require('cors');
const bcrypt = require('bcryptjs');

const app = express();
app.use(cors());
app.use(express.json());

// MySQL Connection Pool
const pool = mysql.createPool({
  host: process.env.DB_HOST || 'localhost',
  user: process.env.DB_USER || 'root',
  password: process.env.DB_PASSWORD || '',
  database: process.env.DB_NAME || 'pawsitivecare',
  waitForConnections: true,
  connectionLimit: 10
});

// ==========================================
// 1. AUTHENTICATION (Signup & Login)
// ==========================================
app.post('/api/auth/signup', async (req, res) => {
  try {
    const { full_name, email, phone, password, role, org_name } = req.body;
    const password_hash = await bcrypt.hash(password, 10);

    const [result] = await pool.query(
      'INSERT INTO users (full_name, email, phone, password_hash, role, org_name) VALUES (?, ?, ?, ?, ?, ?)',
      [full_name, email, phone, password_hash, role || 'adopter', role === 'rescuer' ? org_name : null]
    );

    res.status(201).json({
      user_id: result.insertId,
      full_name,
      email,
      phone,
      role: role || 'adopter',
      org_name: role === 'rescuer' ? org_name : null
    });
  } catch (err) {
    if (err.code === 'ER_DUP_ENTRY') {
      return res.status(409).json({ error: 'Email already registered' });
    }
    res.status(500).json({ error: err.message });
  }
});

app.post('/api/auth/login', async (req, res) => {
  try {
    const { email, password } = req.body;
    const [rows] = await pool.query('SELECT * FROM users WHERE email = ?', [email]);

    if (rows.length === 0) {
      return res.status(401).json({ error: 'Invalid email or password' });
    }

    const user = rows[0];
    const isMatch = await bcrypt.compare(password, user.password_hash);
    if (!isMatch) {
      return res.status(401).json({ error: 'Invalid email or password' });
    }

    const { password_hash, ...safeUser } = user;
    res.json(safeUser);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// ==========================================
// 2. ANIMALS (Sanctuary Directory)
// ==========================================
app.get('/api/animals', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM animals ORDER BY created_at DESC');
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.post('/api/animals', async (req, res) => {
  try {
    const {
      animal_id, name, species, breed, age, sex,
      rescued_location, status, monthly_need, image_url, story, medical_history
    } = req.body;

    const id = animal_id || `PAW-${new Date().getFullYear()}-${Math.floor(100 + Math.random() * 900)}`;

    await pool.query(
      `INSERT INTO animals 
       (animal_id, name, species, breed, age, sex, rescued_location, status, monthly_need, current_support, image_url, story, medical_history)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 0, ?, ?, ?)`,
      [id, name, species, breed, age, sex || 'Unknown', rescued_location, status || 'Under Treatment', monthly_need, image_url, story, medical_history]
    );

    res.status(201).json({ message: 'Animal profile added', animal_id: id });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// ==========================================
// 3. RESCUE REPORTS (Emergency Intake & Triage)
// ==========================================
app.get('/api/reports', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM rescue_reports ORDER BY created_at DESC');
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.post('/api/reports', async (req, res) => {
  try {
    const {
      reporter_user_id, reporter_name, contact_phone, species,
      animal_count, animal_condition, urgency, location, date_observed, notes
    } = req.body;

    const report_id = `REP-${Math.floor(1000 + Math.random() * 9000)}`;

    await pool.query(
      `INSERT INTO rescue_reports
       (report_id, reporter_user_id, reporter_name, contact_phone, species, animal_count, animal_condition, urgency, location, date_observed, notes)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
      [report_id, reporter_user_id || null, reporter_name, contact_phone, species, animal_count || 1, animal_condition, urgency || 'Medium', location, date_observed || 'Just now', notes]
    );

    res.status(201).json({ message: 'Rescue report submitted', report_id });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.patch('/api/reports/:id', async (req, res) => {
  try {
    const { status, assigned_team } = req.body;
    await pool.query(
      'UPDATE rescue_reports SET status = COALESCE(?, status), assigned_team = COALESCE(?, assigned_team) WHERE report_id = ?',
      [status, assigned_team, req.params.id]
    );
    res.json({ message: 'Rescue report updated' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// ==========================================
// 4. SPONSORSHIP PLANS & VIRTUAL ADOPTIONS
// ==========================================
app.get('/api/plans', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM sponsorship_plans ORDER BY monthly_amount ASC');
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.get('/api/adoptions', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM virtual_adoptions ORDER BY created_at DESC');
    res.json(rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.post('/api/adoptions', async (req, res) => {
  const conn = await pool.getConnection();
  try {
    await conn.beginTransaction();

    const { animal_id, supporter_user_id, supporter_name, plan_id, amount } = req.body;
    const adoption_id = `VAD-${Math.floor(1000 + Math.random() * 9000)}`;
    const certificate_id = `CERT-PAW-${Math.floor(1000 + Math.random() * 9000)}`;
    const adopted_date = new Date().toISOString().split('T')[0];

    await conn.query(
      `INSERT INTO virtual_adoptions
       (adoption_id, animal_id, supporter_user_id, supporter_name, plan_id, amount, certificate_id, adopted_date)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?)`,
      [adoption_id, animal_id, supporter_user_id || null, supporter_name, plan_id, amount, certificate_id, adopted_date]
    );

    // Update the animal's current monthly support total
    await conn.query(
      'UPDATE animals SET current_support = current_support + ? WHERE animal_id = ?',
      [amount, animal_id]
    );

    await conn.commit();
    res.status(201).json({ adoption_id, certificate_id, adopted_date });
  } catch (err) {
    await conn.rollback();
    res.status(500).json({ error: err.message });
  } finally {
    conn.release();
  }
});

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => {
  console.log(`PawsitiveCare API running on http://localhost:${PORT}`);
});