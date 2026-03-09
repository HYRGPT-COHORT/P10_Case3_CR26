<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Flights</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        .container {
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.3);
            max-width: 1200px;
            margin: 20px auto;
        }
        h1 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
            font-size: 32px;
        }
        .tabs {
            display: flex;
            gap: 10px;
            margin-bottom: 30px;
            border-bottom: 3px solid #ddd;
        }
        .tab {
            padding: 15px 35px;
            background: #f5f5f5;
            border: none;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            border-radius: 8px 8px 0 0;
            transition: all 0.3s;
            color: #666;
        }
        .tab.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            transform: translateY(3px);
        }
        .tab:hover:not(.active) {
            background: #e0e0e0;
        }
        .tab-content {
            display: none;
        }
        .tab-content.active {
            display: block;
            animation: fadeIn 0.5s;
        }
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        th {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 15px;
            text-align: left;
            font-weight: bold;
            font-size: 14px;
        }
        td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #eee;
            font-size: 14px;
        }
        tr:hover {
            background: #f9f9f9;
        }
        tr:last-child td {
            border-bottom: none;
        }
        .no-data {
            text-align: center;
            padding: 60px;
            color: #999;
            font-size: 18px;
        }
        .no-data-icon {
            font-size: 48px;
            margin-bottom: 15px;
        }
        .back-link {
            text-align: center;
            margin-top: 30px;
        }
        .back-link a {
            color: #667eea;
            text-decoration: none;
            font-size: 16px;
            font-weight: bold;
        }
        .back-link a:hover {
            text-decoration: underline;
        }
        .flight-number {
            font-weight: bold;
            color: #667eea;
        }
        .route {
            color: #555;
        }
        .price {
            color: #27ae60;
            font-weight: bold;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>  View Flights</h1>

    <div class="tabs">
        <button class="tab active" onclick="showTab('upcoming')"> Upcoming Journeys</button>
        <button class="tab" onclick="showTab('completed')">  Completed Journeys</button>
    </div>


    <div id="upcoming" class="tab-content active">
        <c:choose>
            <c:when test="${not empty upcomingFlights}">
                <table>
                    <thead>
                    <tr>
                        <th>Flight No</th>
                        <th>Route</th>
                        <th>Departure</th>
                        <th>Arrival</th>
                        <th>Capacity</th>
                        <th>Price/Seat</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="flight" items="${upcomingFlights}">
                        <tr>
                            <td class="flight-number">${flight.flightNumber}</td>
                            <td class="route">${flight.source} → ${flight.destination}</td>
                            <td>${flight.departureTime}</td>
                            <td>${flight.arrivalTime}</td>
                            <td>${flight.capacity} seats</td>
                            <td class="price">₹${flight.pricePerSeat}</td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="no-data">
                    <div class="no-data-icon"></div>
                    <p>No upcoming flights with bookings found.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- Completed Flights Tab -->
    <div id="completed" class="tab-content">
        <c:choose>
            <c:when test="${not empty completedFlights}">
                <table>
                    <thead>
                    <tr>
                        <th>Flight No</th>
                        <th>Route</th>
                        <th>Departure</th>
                        <th>Arrival</th>
                        <th>Capacity</th>
                        <th>Price/Seat</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="flight" items="${completedFlights}">
                        <tr>
                            <td class="flight-number">${flight.flightNumber}</td>
                            <td class="route">${flight.source} → ${flight.destination}</td>
                            <td>${flight.departureTime}</td>
                            <td>${flight.arrivalTime}</td>
                            <td>${flight.capacity} seats</td>
                            <td class="price">₹${flight.pricePerSeat}</td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <div class="no-data">
                    <div class="no-data-icon"></div>
                    <p>No completed flights with bookings found.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <div class="back-link">
        <a href="${pageContext.request.contextPath}/admin/dashboard">← Back to Dashboard</a>
    </div>
</div>

<script>
    function showTab(tabName) {
        // Hide all tab contents
        var contents = document.getElementsByClassName('tab-content');
        for (var i = 0; i < contents.length; i++) {
            contents[i].classList.remove('active');
        }

        // Remove active class from all tabs
        var tabs = document.getElementsByClassName('tab');
        for (var i = 0; i < tabs.length; i++) {
            tabs[i].classList.remove('active');
        }

        // Show selected tab
        document.getElementById(tabName).classList.add('active');
        event.target.classList.add('active');
    }
</script>
</body>
</html>
