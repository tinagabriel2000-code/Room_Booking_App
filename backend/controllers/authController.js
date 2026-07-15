const db = require("../config/db");

const {
    hashPassword,
    comparePassword
} = require("../utils/password");

const generateToken = require("../utils/generateToken");

const register = async (req, res) => {

    try {

        const { name, email, password } = req.body;

        // Check if all fields are provided
        if (!name || !email || !password) {

            return res.status(400).json({
                message: "All fields are required."
            });

        }

        // Check if email already exists
        db.query(
            "SELECT * FROM users WHERE email = ?",
            [email],
            async (error, results) => {

                if (error) {

                    return res.status(500).json({
                        message: "Database error.",
                        error
                    });

                }

                if (results.length > 0) {

                    return res.status(400).json({
                        message: "Email already exists."
                    });

                }

                // Hash the password
                const hashedPassword = await hashPassword(password);

                // Insert new customer
                db.query(
                    "INSERT INTO users (name, email, password_hash, role) VALUES (?, ?, ?, ?)",
                    [name, email, hashedPassword, "customer"],
                    (error) => {

                        if (error) {

                            return res.status(500).json({
                                message: "Failed to register user.",
                                error
                            });

                        }

                        return res.status(201).json({
                            message: "Registration successful."
                        });

                    }
                );

            }
        );

    } catch (error) {

        return res.status(500).json({
            message: "Server error.",
            error
        });

    }

};

const login = async (req, res) => {

    try {

        const { email, password } = req.body;

        // Check if email and password are provided
        if (!email || !password) {

            return res.status(400).json({
                message: "Email and password are required."
            });

        }

        // Find user by email
        db.query(
            "SELECT * FROM users WHERE email = ?",
            [email],
            async (error, results) => {

                if (error) {

                    return res.status(500).json({
                        message: "Database error.",
                        error
                    });

                }

                // User not found
                if (results.length === 0) {

                    return res.status(401).json({
                        message: "Invalid email or password."
                    });

                }

                const user = results[0];

                // Compare password
                const isMatch = await comparePassword(
                    password,
                    user.password_hash
                );

                if (!isMatch) {

                    return res.status(401).json({
                        message: "Invalid email or password."
                    });

                }

                // Generate JWT
                const token = generateToken(user);

                // Login successful
                return res.status(200).json({

                    message: "Login successful.",

                    token,

                    user: {
                        id: user.id,
                        name: user.name,
                        email: user.email,
                        role: user.role
                    }

                });

            }
        );

    } catch (error) {

        return res.status(500).json({

            message: "Server error.",

            error

        });

    }

};

module.exports = {

    register,

    login

};

