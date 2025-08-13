// backend/db.js
import oracledb from "oracledb";

let pool;

export async function initPool() {
  if (pool) return pool;
  pool = await oracledb.createPool({
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    connectString: process.env.DB_CONNECT_STRING,
    poolMin: 1,
    poolMax: 4,
    poolIncrement: 1
  });
  return pool;
}

export async function closePool() {
  if (pool) {
    await pool.close(0);
    pool = undefined;
  }
}

export async function query(sql, binds = {}, options = {}) {
  const cn = await pool.getConnection();
  try {
    const result = await cn.execute(sql, binds, {
      outFormat: oracledb.OUT_FORMAT_OBJECT,
      ...options,
    });
    return result;
  } finally {
    await cn.close();
  }
}

export async function execPLSQL(plsql, binds = {}) {
  const cn = await pool.getConnection();
  try {
    await cn.execute(plsql, binds, { autoCommit: true });
    return { ok: true };
  } finally {
    await cn.close();
  }
}