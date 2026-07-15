const express = require("express");

const router = express.Router();

const {
    register,
    login
} = require("../controllers/authController");

const authMiddleware = require("../middleware/authMiddleware");


// Register a new customer
router.post("/register", register);


// Login (Admin or Customer)
router.post("/login", login);


module.exports = router;