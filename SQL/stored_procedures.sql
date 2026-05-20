USE LittleLemonDB;

DELIMITER //

CREATE PROCEDURE GetMaxQuantity()
BEGIN
    SELECT MAX(Quantity) AS MaxQuantity
    FROM Orders;
END //

CREATE PROCEDURE ManageBooking(
    IN booking_id INT,
    IN booking_date DATE,
    IN table_number INT,
    IN customer_id INT
)
BEGIN
    INSERT INTO Bookings
    (BookingID, BookingDate, TableNumber, CustomerID)
    VALUES
    (booking_id, booking_date, table_number, customer_id);
END //

CREATE PROCEDURE UpdateBooking(
    IN booking_id INT,
    IN new_date DATE
)
BEGIN
    UPDATE Bookings
    SET BookingDate = new_date
    WHERE BookingID = booking_id;
END //

CREATE PROCEDURE AddBooking(
    IN booking_id INT,
    IN customer_id INT,
    IN booking_date DATE,
    IN table_number INT
)
BEGIN
    INSERT INTO Bookings
    (BookingID, CustomerID, BookingDate, TableNumber)
    VALUES
    (booking_id, customer_id, booking_date, table_number);
END //

CREATE PROCEDURE CancelBooking(
    IN booking_id INT
)
BEGIN
    DELETE FROM Bookings
    WHERE BookingID = booking_id;
END //

DELIMITER ;
