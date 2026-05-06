import type { NextApiRequest, NextApiResponse } from "next";
import pool from "../../../components/db";

export default async function handler(req: NextApiRequest, res: NextApiResponse) {
    if (req.method === "POST") {
        const { id, face } = req.body;

        try {
            const conn = await pool.getConnection();

            await conn.query(
                "UPDATE professional SET prof_faceId = ? WHERE prof_id = ?",
                [JSON.stringify(face), id]
            );

            conn.release();

            return res.status(200).json({ message: "Face salva" });
        } catch (err) {
            console.error(err);
            return res.status(500).json({ message: "Erro" });
        }
    }
}