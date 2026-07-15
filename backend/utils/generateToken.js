const jwt = require("jsonwebtoken");

/**
 * Generate a JWT token for an authenticated user.
 *
 * @param {Object} user - Logged in user.
 * @returns {string} JWT token.
 */
const generateToken = (user) => {

    return jwt.sign(

        {
            id: user.id,
            role: user.role
        },

        process.env.JWT_SECRET,

        {
            expiresIn: "1d"
        }

    );

};

module.exports = generateToken;