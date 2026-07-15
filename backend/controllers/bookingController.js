const db = require("../config/db");


// ============================
// CREATE BOOKING (Customer)
// ============================

const createBooking = (req, res) => {


    const customerId = req.user.id;


    const {
        room_id
    } = req.body;



    // Check if room_id exists
    if (!room_id) {
        return res.status(400).json({
            message: "Room ID is required."
        });
    }



    // Step 1:
    // Check room availability

    const checkRoomSql = `
        SELECT * 
        FROM rooms
        WHERE id = ?
    `;



    db.query(
        checkRoomSql,
        [room_id],
        (err, rooms) => {


            if (err) {
                return res.status(500).json({
                    message: "Database error",
                    error: err
                });
            }



            // Room does not exist

            if (rooms.length === 0) {
                return res.status(404).json({
                    message: "Room not found."
                });
            }



            const room = rooms[0];



            // Room already occupied

            if (room.status === "occupied") {

                return res.status(400).json({
                    message: "Room already booked."
                });

            }



            // Step 2:
            // Create booking

            const bookingSql = `
                INSERT INTO bookings
                (room_id, customer_id)
                VALUES (?, ?)
            `;



            db.query(
                bookingSql,
                [room_id, customerId],
                (err, result) => {


                    if (err) {
                        return res.status(500).json({
                            message: "Booking creation failed",
                            error: err
                        });
                    }



                    // Step 3:
                    // Change room status

                    const updateRoomSql = `
                        UPDATE rooms
                        SET status = 'occupied'
                        WHERE id = ?
                    `;



                    db.query(
                        updateRoomSql,
                        [room_id],
                        (err) => {


                            if (err) {
                                return res.status(500).json({
                                    message: "Room update failed",
                                    error: err
                                });
                            }



                            res.status(201).json({

                                message: "Room booked successfully.",

                                bookingId: result.insertId

                            });



                        }
                    );



                }
            );



        }
    );


};



module.exports = {
    createBooking
};