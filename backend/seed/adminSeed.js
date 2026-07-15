const path = require("path");

require("dotenv").config({
    path: path.join(__dirname, "..", ".env")
});

const db = require("../config/db");
const { hashPassword } = require("../utils/password");

const createAdmin = async () => {

    try {

        const adminPassword = await hashPassword("admin123");

        db.query(
            "INSERT INTO users (name, email, password_hash, role) VALUES (?, ?, ?, ?)",
            [
                "Admin",
                "admin@gmail.com",
                adminPassword,
                "admin"
            ],
            (error) => {

                if (error) {
                    console.log(error);
                    return;
                }

                console.log("Admin account created successfully.");

                process.exit();

            }
        );

    } catch (error) {

        console.log(error);

        process.exit();

    }

};

createAdmin();