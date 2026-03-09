<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!--
VIEW: booking-form.jsp
First step: Enter journey date and number of passengers
-->
<!DOCTYPE html>
<html>
<head>
    <title>Book Flight</title>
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
        .container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }
        h1 {
            color: #333;
            margin-bottom: 20px;
        }
        .flight-info {
            background: #f5f5f5;
            padding: 20px;
            border-radius: 5px;
            margin-bottom: 30px;
        }
        .flight-info h3 {
            color: #667eea;
            margin-bottom: 10px;
        }
        .flight-info p {
            margin: 5px 0;
            color: #555;
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            color: #555;
            font-weight: bold;
        }
        input[type="date"],
        input[type="number"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
        }
        .error {
            color: red;
            font-size: 12px;
            margin-top: 5px;
        }
        .error-message {
            background: #f8d7da;
            color: #721c24;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 20px;
        }
        .btn {
            padding: 12px 30px;
            background: #667eea;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
        }
        .btn:hover {
            background: #5568d3;
        }
        .back-link {
            display: inline-block;
            margin-top: 20px;
            color: #667eea;
            text-decoration: none;
        }
        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Book Your Flight</h1>

    <div class="flight-info">
        <h3>Flight Details</h3>
        <p><strong>Flight Number:</strong> ${flight.flightNumber}</p>
        <p><strong>Route:</strong> ${flight.source} → ${flight.destination}</p>
        <p><strong>Departure:</strong> ${flight.departureTime}</p>
        <p><strong>Arrival:</strong> ${flight.arrivalTime}</p>
        <p><strong>Price per seat:</strong> ₹${flight.pricePerSeat}</p>
    </div>

    <c:if test="${not empty errorMessage}">
        <div class="error-message">${errorMessage}</div>
    </c:if>


    <%--@elvariable id="bookingForm" type=""--%>
    <form:form method="POST" action="${pageContext.request.contextPath}/booking/form?flightId=${flight.flightId}" modelAttribute="bookingForm">


        <div class="form-group">
            <label>Journey Date:</label>
            <form:input path="journeyDate" type="date" />
            <form:errors path="journeyDate" cssClass="error" />
        </div>

        <div class="form-group">
            <label>Number of Passengers:</label>
            <form:input path="seats" type="number" min="1" max="10" />
            <form:errors path="seats" cssClass="error" />
        </div>

        <button type="submit" class="btn">Proceed to Add Passengers</button>
    </form:form>

        <a href="${pageContext.request.contextPath}/" class="back-link">← Back to Search</a>
</div>
</body>
</html>
