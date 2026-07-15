const jwt = require("jsonwebtoken");


const authMiddleware = (req, res, next) => {

    // Get token from header
    const authHeader = req.headers.authorization;


    // Check if token exists
    if (!authHeader) {
        return res.status(401).json({
            message: "No token provided. Access denied."
        });
    }


    // Token format:
    // Bearer token_here

    const token = authHeader.split(" ")[1];


    try {

        // Verify token
        const decoded = jwt.verify(
            token,
            process.env.JWT_SECRET
        );


        // Store user information in request
        req.user = decoded;


        // Continue to next function
        next();


    } catch (error) {

        return res.status(401).json({
            message: "Invalid token."
        });

    }

};


module.exports = authMiddleware;