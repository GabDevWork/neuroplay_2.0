import type { NextApiRequest, NextApiResponse } from "next";
import pool from "../../../components/db";

function euclideanDistance(a: number[], b: number[]) {
    return Math.sqrt(
        a.reduce((sum, val, i) => sum + Math.pow(val - b[i], 2), 0)
    );
}

export default async function handler(req: NextApiRequest, res: NextApiResponse) {
    const { face } = req.body;

    try {
        const connection = await pool.getConnection();

        const [rows]: any[] = await connection.query(`
            SELECT prof_id as id, prof_faceId as face, prof_desc as role FROM professional
            WHERE prof_faceId IS NOT NULL
            UNION
            SELECT stu_id as id, stu_faceId as face, 'Estudante' as role FROM student
            WHERE stu_faceId IS NOT NULL
        `);

        connection.release();

        for (let user of rows) {
            const dbFace = JSON.parse(user.face);

            const distance = euclideanDistance(face, dbFace);

            if (distance < 0.5) { // threshold
                return res.status(200).json({
                    id: user.id,
                    role: user.role
                });
            }
        }

        return res.status(401).json({ message: "Face não reconhecida" });

    } catch (error) {
        console.error(error);
        return res.status(500).json({ message: "Erro interno" });
    }
}


