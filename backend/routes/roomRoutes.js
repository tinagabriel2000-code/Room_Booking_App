const express = require("express");

const router = express.Router();


const {
    addRoom,
    getRooms,
    updateRoom
} = require("../controllers/roomController");


// Middleware
const authMiddleware = require("../middleware/authMiddleware");
const roleMiddleware = require("../middleware/roleMiddleware");



// ============================
// GET ALL ROOMS
// Available for everyone
// ============================

router.get(
    "/",
    getRooms
);




// ============================
// ADD ROOM
// Admin only
// ============================

router.post(
    "/",
    authMiddleware,
    roleMiddleware("admin"),
    addRoom
);




// ============================
// UPDATE ROOM
// Admin only
// ============================

router.put(
    "/:id",
    authMiddleware,
    roleMiddleware("admin"),
    updateRoom
);



module.exports = router;