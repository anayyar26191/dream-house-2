// backend/server.js
import "dotenv/config";
import express from "express";
import cors from "cors";
import { initPool, closePool, query, execPLSQL } from "./db.js";

const app = express();
app.use(cors());
app.use(express.json());

app.get("/api/health", (_req, res) => res.json({ ok: true }));

// ---------- STAFF ----------
app.get("/api/staff", async (req, res) => {
  try {
    const r = await query(
      `SELECT Staffno, Fname, Lname, Position, BranchNo, Salary, Telephone, Email
         FROM DH_Staff
         ORDER BY Staffno`
    );
    // return both {staffList:[]} and array for max compatibility
    res.json({
      ok: true,
      staffList: r.rows ?? [],
      data: r.rows ?? []
    });
  } catch (e) {
    res.status(500).json({ ok: false, error: e.message });
  }
});

app.post("/api/hire-staff", async (req, res) => {
  try {
    const b = req.body;
    await execPLSQL(
      `BEGIN staff_hire_sp(
          :p_staffno, :p_first_name, :p_last_name, :p_position, :p_sex,
          :p_dob, :p_salary, :p_branchno, :p_telephone, :p_mobile, :p_email
        ); END;`,
      {
        p_staffno: b.staffno,
        p_first_name: b.fname,
        p_last_name: b.lname,
        p_position: b.position,
        p_sex: b.sex,
        p_dob: new Date(b.dob),
        p_salary: b.salary,
        p_branchno: b.branchno,
        p_telephone: b.telno,
        p_mobile: b.mobno,
        p_email: b.email
      }
    );
    res.json({ ok: true });
  } catch (e) {
    res.status(500).json({ ok: false, error: e.message });
  }
});

app.put("/api/update-staff", async (req, res) => {
  try {
    const b = req.body;
    await execPLSQL(
      `BEGIN update_staff_details(:p_staffno, :p_new_salary, :p_new_phone_number, :p_new_email); END;`,
      {
        p_staffno: b.staffno,
        p_new_salary: b.salary,
        p_new_phone_number: b.telephone,
        p_new_email: b.email
      }
    );
    res.json({ ok: true });
  } catch (e) {
    res.status(500).json({ ok: false, error: e.message });
  }
});

app.delete("/api/staff/:staffno", async (req, res) => {
  try {
    await execPLSQL(`DELETE FROM DH_Staff WHERE Staffno = :s`, { s: req.params.staffno });
    res.json({ ok: true });
  } catch (e) {
    res.status(500).json({ ok: false, error: e.message });
  }
});

// ---------- CLIENT ----------
app.post("/api/register-client", async (req, res) => {
  try {
    const b = req.body;
    await execPLSQL(
      `BEGIN register_new_client(:c,:f,:l,:t,:st,:ct,:em,:pt,:mr); END;`,
      {
        c: b.clientno, f: b.fname, l: b.lname, t: b.telno,
        st: b.street, ct: b.city, em: b.email, pt: b.preftype, mr: b.maxrent
      }
    );
    res.json({ ok: true });
  } catch (e) {
    res.status(500).json({ ok: false, error: e.message });
  }
});

app.put("/api/update-client", async (req, res) => {
  try {
    const b = req.body;
    await execPLSQL(
      `BEGIN update_clients_details(:c,:f,:l,:t,:st,:ct,:em,:pt,:mr); END;`,
      {
        c: b.clientno, f: b.fname, l: b.lname, t: b.telno,
        st: b.street, ct: b.city, em: b.email, pt: b.preftype, mr: b.maxrent
      }
    );
    res.json({ ok: true });
  } catch (e) {
    res.status(500).json({ ok: false, error: e.message });
  }
});

// ---------- BRANCH ----------
app.put("/api/update-branch", async (req, res) => {
  try {
    const b = req.body;
    await execPLSQL(
      `BEGIN update_branch_address(:bn,:st,:ct); END;`,
      { bn: b.branchno, st: b.street, ct: b.city }
    );
    res.json({ ok: true });
  } catch (e) {
    res.status(500).json({ ok: false, error: e.message });
  }
});

app.post("/api/open-branch", async (req, res) => {
  try {
    const b = req.body;
    await execPLSQL(
      `BEGIN new_branch(:bn,:st,:ct,:pc); END;`,
      { bn: b.branchno, st: b.street, ct: b.city, pc: b.postcode }
    );
    res.json({ ok: true });
  } catch (e) {
    res.status(500).json({ ok: false, error: e.message });
  }
});

// ---------- START ----------
const PORT = process.env.PORT || 3000;
initPool()
  .then(() => {
    app.listen(PORT, () => console.log(`✅ API up at http://localhost:${PORT}`));
  })
  .catch((e) => {
    console.error("❌ Failed to start:", e);
    process.exit(1);
  });

process.on("SIGINT", async () => {
  await closePool();
  process.exit(0);
});