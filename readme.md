Vehicle_Rental_System <br>
The Vehicle Rental System is a functional system for managing vehicle rentals including vehicle listings, user registration, bookings, payments, and maintenance.<br>
This system allows users to register, book vehicles, make payments, and provide reviews, while also managing vehicle details such as brand, model, price, and their availabilities. <br>

Once the application is up and running you can use the various features like:<br>
User : user details to manage bookings.<br>
Vehicle Search and Booking: Search for vehicles by category, brand, model, etc., and make bookings.<br>
Payment Integration: Make payments for your bookings and track payment status.<br>
Review System: Leave feedback on vehicles that rented. <br>

The system uses the following tables to manage the database:
1. users: Stores user information (username, email, phone, password).<br>
2. useraddress: Stores user address details linked to the users table.<br>
3. userdrivinglicense: Stores driving license information linked to the users table.<br>
4. vehiclebrand: Stores vehicle brand information (Kia, Toyota, etc.).<br>
5. vehiclemodel: Stores vehicle model information linked to vehiclebrand.<br>
6. vehiclecategory: Stores categories like two-wheelers, four-wheelers, etc.<br>
7. vehicle: Stores individual vehicle details, linked to vehiclebrand, vehiclemodel, and vehiclecategory.<br>
8. price: Stores rental prices for vehicles based on hourly, daily, and weekly rates.<br>
9. booking: Stores booking details (user, vehicle, dates, locations, status, and total price).<br>
10. payment: Stores payment status and information linked to bookings and pricing.<br>
11. maintenance: Tracks vehicle maintenance schedules and costs.<br>
12. review: Allows users to review vehicles based on their rental experience.<br>

my table contains -<br>
- Primary Keys<br>
- Foreign Keys<br>
- Constraints<br>
- Relationships One-to-Many, one to one, many to one, many to many<br>

API documentation is created using swagger.<br>

It includes:<br>
- GET<br>
- POST<br>
- PUT<br>
- DELETE<br>

