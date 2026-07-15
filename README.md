# Room Booking Application

A mobile room booking application built using Flutter, Node.js, Express.js, and MySQL.

## Features

### Authentication
- Customer registration
- Login with JWT authentication
- Role-based access (Admin / Customer)

### Admin Features
- View rooms
- Add rooms
- Edit rooms

### Customer Features
- View rooms
- Book available rooms

### Booking Logic
- Prevents double booking
- Backend checks room availability before creating a booking

## Technologies

### Frontend
- Flutter

## How to Run
flutter pub get
flutter run

### Backend
- Node.js
- Express.js

### Database
- MySQL

## Database Tables

- users
- rooms
- bookings

## How to Run

### Backend

```bash
npm install
node server.js