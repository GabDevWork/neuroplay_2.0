import mysql from 'mysql2/promise';

const pool = mysql.createPool({
    host: 'localhost',
    user: 'root',
    password: 'ingrid',
    database: 'neuro_play',
    waitForConnections: true,
    connectionLimit: 10,
    queueLimit: 0
});

export default pool;