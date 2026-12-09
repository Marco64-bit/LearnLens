require('dotenv').config();

const express = require('express');
const { Pool } = require('pg');
const path = require('path');

const app = express();
const PORT = process.env.PORT || 3000;

app.use(express.json());

// PostgreSQL connection
const pool = new Pool({
    host: process.env.DB_HOST,
    port: Number(process.env.DB_PORT),
    database: process.env.DB_NAME,
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD
});

// Frontend files
app.use(express.static(
    path.join(__dirname, '../frontend')
));

// Health Check API
app.get('/api/health', async (req, res) => {
    try {
        await pool.query('SELECT 1');

        res.json({
            status: 'healthy',
            application: 'LearnLens',
            database: 'connected'
        });
    } catch (error) {
        console.error(error.message);

        res.status(503).json({
            status: 'unhealthy',
            database: 'disconnected'
        });
    }
});

// Get all topics
app.get('/api/topics', async (req, res) => {
    try {
        const result = await pool.query(
            'SELECT * FROM topics ORDER BY topic_id'
        );

        res.json(result.rows);
    } catch (error) {
        console.error(error.message);
        res.status(500).json({
            error: 'Failed to load topics'
        });
    }
});

// Get all quizzes
app.get('/api/quizzes', async (req, res) => {
    try {
        const result = await pool.query(
            'SELECT * FROM quizzes ORDER BY quiz_id'
        );

        res.json(result.rows);
    } catch (error) {
        console.error(error.message);
        res.status(500).json({
            error: 'Failed to load quizzes'
        });
    }
});

// Start Server
app.listen(PORT, '0.0.0.0', () => {
    console.log(`LearnLens running on port ${PORT}`);
});
