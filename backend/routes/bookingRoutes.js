const express = require("express");

const router = express.Router();


const {
    createBooking
} = require("../controllers/bookingController");


// Middleware
const authMiddleware = require("../middleware/authMiddleware");
const roleMiddleware = require("../middleware/roleMiddleware");



// ============================
// CREATE BOOKING
// Customer only
// ============================

router.post(
    "/",
    authMiddleware,
    roleMiddleware("customer"),
    createBooking
);



module.exports = router;