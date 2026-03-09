<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Tickets</title>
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
            padding: 20px;
        }
        .header {
            background: white;
            padding: 15px 30px;
            border-radius: 10px;
            margin-bottom: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .header h2 {
            color: #333;
        }
        .header-right {
            display: flex;
            gap: 20px;
            align-items: center;
        }
        .user-email {
            color: #666;
        }
        .logout-btn {
            padding: 8px 20px;
            background: #dc3545;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
        .logout-btn:hover {
            background: #c82333;
        }
        .container {
            max-width: 1000px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }
        .page-title {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }
        h1 {
            color: #333;
        }
        .back-link {
            padding: 10px 20px;
            background: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
        .back-link:hover {
            background: #5a6268;
        }
        .booking-summary {
            background: #f5f5f5;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 30px;
            border-left: 4px solid #667eea;
        }
        .booking-summary h3 {
            color: #667eea;
            margin-bottom: 15px;
        }
        .summary-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 15px;
        }
        .summary-item {
            display: flex;
            flex-direction: column;
        }
        .summary-label {
            font-size: 12px;
            color: #666;
            margin-bottom: 5px;
        }
        .summary-value {
            font-size: 16px;
            color: #333;
            font-weight: 500;
        }
        h2 {
            color: #333;
            margin-bottom: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }
        th {
            background: #667eea;
            color: white;
            padding: 12px;
            text-align: left;
            font-weight: 500;
        }
        td {
            padding: 12px;
            border-bottom: 1px solid #ddd;
        }
        tr:hover {
            background: #f5f5f5;
        }
        .status-badge {
            padding: 5px 10px;
            border-radius: 15px;
            font-size: 12px;
            font-weight: bold;
        }
        .status-confirmed {
            background: #d4edda;
            color: #155724;
        }
        .status-cancelled {
            background: #f8d7da;
            color: #721c24;
        }
    </style>
</head>
<body>
<div class="header">
    <h2>Flight Reservation System</h2>
    <div class="header-right">
        <span class="user-email">Welcome, ${user.email}</span>
        <a href="${pageContext.request.contextPath}/logout" class="logout-btn">Logout</a>
    </div>
</div>

<div class="container">
    <div class="page-title">
        <h1>Booking Details</h1>
        <a href="${pageContext.request.contextPath}/user/my-bookings" class="back-link">← Back to Bookings</a>
    </div>

    <div class="booking-summary">
        <h3>Booking #${booking.bookingId}</h3>
        <div class="summary-grid">
            <div class="summary-item">
                <span class="summary-label">Flight Number</span>
                <span class="summary-value">${flight.flightNumber}</span>
            </div>
            <div class="summary-item">
                <span class="summary-label">Route</span>
                <span class="summary-value">${flight.source} → ${flight.destination}</span>
            </div>
            <div class="summary-item">
                <span class="summary-label">Journey Date</span>
                <span class="summary-value">
                        <fmt:formatDate value="${booking.journeyDate}" pattern="dd-MMM-yyyy" />
                    </span>
            </div>
            <div class="summary-item">
                <span class="summary-label">Departure Time</span>
                <span class="summary-value">${flight.departureTime}</span>
            </div>
            <div class="summary-item">
                <span class="summary-label">Arrival Time</span>
                <span class="summary-value">${flight.arrivalTime}</span>
            </div>
            <div class="summary-item">
                <span class="summary-label">Total Amount</span>
                <span class="summary-value">₹${booking.totalPrice}</span>
            </div>
        </div>
    </div>

    <h2>Passenger Details</h2>
    <table>
        <thead>
        <tr>
            <th>PNR Number</th>
            <th>Passenger Name</th>
            <th>Age</th>
            <th>Gender</th>
            <th>Status</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${tickets}" var="ticket">
            <tr>
                <td>${ticket.ticketId}</td>
                <td>${ticket.passengerName}</td>
                <td>${ticket.passengerAge}</td>
                <td>${ticket.passengerGender}</td>
                <td>
                            <span class="status-badge ${ticket.status == 'CONFIRMED' ? 'status-confirmed' : 'status-cancelled'}">
                                    ${ticket.status}
                            </span>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>
