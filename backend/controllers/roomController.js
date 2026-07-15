const db = require("../config/db");


// ============================
// ADD ROOM (Admin)
// ============================

const addRoom = (req, res) => {

    const {
        name,
        price,
        status
    } = req.body;


    // Basic validation
    if (!name || !price) {
        return res.status(400).json({
            message: "Name and price are required."
        });
    }


    const roomStatus = status || "available";


    const sql = `
        INSERT INTO rooms 
        (name, price, status)
        VALUES (?, ?, ?)
    `;


    db.query(
        sql,
        [name, price, roomStatus],
        (err, result) => {

            if (err) {
                return res.status(500).json({
                    message: "Database error",
                    error: err
                });
            }


            res.status(201).json({
                message: "Room added successfully.",
                roomId: result.insertId
            });

        }
    );

};



// ============================
// GET ALL ROOMS
// ============================

const getRooms = (req, res) => {


    const sql = `
        SELECT * FROM rooms
    `;


    db.query(
        sql,
        (err, results) => {


            if (err) {
                return res.status(500).json({
                    message: "Database error",
                    error: err
                });
            }


            res.json(results);

        }
    );

};



// ============================
// UPDATE ROOM (Admin)
// ============================

const updateRoom = (req, res) => {


    const roomId = req.params.id;


    const {
        name,
        price,
        status
    } = req.body;



    const sql = `
        UPDATE rooms
        SET name = ?, price = ?, status = ?
        WHERE id = ?
    `;


    db.query(
        sql,
        [name, price, status, roomId],
        (err, result) => {


            if (err) {
                return res.status(500).json({
                    message: "Database error",
                    error: err
                });
            }


            if (result.affectedRows === 0) {
                return res.status(404).json({
                    message: "Room not found."
                });
            }


            res.json({
                message: "Room updated successfully."
            });


        }
    );

};



module.exports = {
    addRoom,
    getRooms,
    updateRoom
};