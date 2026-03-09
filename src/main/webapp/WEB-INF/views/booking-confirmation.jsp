<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
  <title>Booking Confirmed</title>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }
    body {
      font-family: Arial, sans-serif;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      padding: 20px;
    }
    .container {
      max-width: 600px;
      background: white;
      padding: 40px;
      border-radius: 10px;
      box-shadow: 0 10px 25px rgba(0,0,0,0.2);
      text-align: center;
    }
    .success-icon {
      font-size: 60px;
      color: #28a745;
      margin-bottom: 20px;
    }
    h1 {
      color: #333;
      margin-bottom: 10px;
    }
    .booking-id {
      color: #667eea;
      font-size: 24px;
      font-weight: bold;
      margin: 20px 0;
    }
    .details {
      background: #f5f5f5;
      padding: 20px;
      border-radius: 5px;
      margin: 20px 0;
      text-align: left;
    }
    .details p {
      margin: 10px 0;
      color: #555;
    }
    .btn {
      display: inline-block;
      padding: 12px 30px;
      background: #667eea;
      color: white;
      text-decoration: none;
      border-radius: 5px;
      margin: 10px;
    }
    .btn:hover {
      background: #5568d3;
    }
  </style>
</head>
<body>
<div class="container">
  <!-- Success icon -->
  <div class="success-icon">✓</div>

  <h1>Booking Confirmed!</h1>
  <p>Your flight has been successfully booked.</p>

  <!-- Booking ID -->
  <div class="booking-id">
    Booking ID: #${bookingId}
  </div>

  <!-- Booking details -->
  <div class="details">
    <p><strong>Flight Number:</strong> ${flight.flightNumber}</p>
    <p><strong>Route:</strong> ${flight.source} → ${flight.destination}</p>
    <p><strong>Journey Date:</strong> ${journeyDate}</p>
    <p><strong>Passengers:</strong> ${numberOfPassengers}</p>
    <p><strong>Total Amount:</strong> ₹${totalAmount}</p>
  </div>

  <!-- Action buttons -->
  <a href="${pageContext.request.contextPath}/user/dashboard" class="btn">Go to Dashboard</a>
  <a href="${pageContext.request.contextPath}/" class="btn">Book Another Flight</a>
</div>
</body>
</html>
