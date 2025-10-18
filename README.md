# Animal Shelter Management System (Clubhouse)

A comprehensive web-based management system for animal shelters built with PHP and MySQL.

## Features
- User management (Admin, Adopter, Donor, Medical, Volunteer, Caretaker)
- Animal registration and tracking
- Adoption process management
- Donation management and receipts
- Cruelty report handling
- Volunteer activity coordination
- Medical procedure tracking
- Kennel management

## Setup Instructions

### Prerequisites
- XAMPP (Apache + MySQL + PHP)
- Web browser

### Installation
1. Clone this repository to your XAMPP htdocs folder
2. Start XAMPP Apache and MySQL services
3. Import `clubhouse_database.sql` into phpMyAdmin
4. Access the application at `http://localhost/finalsubmission-copy/`

### Database Setup
1. Open phpMyAdmin (`http://localhost/phpmyadmin`)
2. Click "Import" tab
3. Choose `clubhouse_database.sql` file
4. Click "Go" to create database and tables

## Project Structure
- `/Adopt_animal/` - Adoption management
- `/Animal_Registration/` - Animal registration and management
- `/Cruelty Report/` - Animal cruelty reporting system
- `/Donation/` - Donation processing and management
- `/Volunteer/` - Volunteer coordination
- `/Medical Procedures/` - Medical tracking
- `/officialLogin/` - Authentication system

## Security Note
This is a development/educational project. For production use:
- Change default database credentials
- Implement proper input validation
- Add HTTPS encryption
- Review security configurations