const bcrypt = require("bcrypt");

/**
 * Hash a plain text password before saving it to the database.
 *
 * @param {string} password - The user's original password.
 * @returns {string} The hashed password.
 */
const hashPassword = async (password) => {
    return await bcrypt.hash(password, 10);
};

/**
 * Compare a plain text password with a hashed password.
 *
 * @param {string} password - Password entered by the user.
 * @param {string} hashedPassword - Password stored in the database.
 * @returns {boolean} True if they match, otherwise false.
 */
const comparePassword = async (password, hashedPassword) => {
    return await bcrypt.compare(password, hashedPassword);
};

module.exports = {
    hashPassword,
    comparePassword
};