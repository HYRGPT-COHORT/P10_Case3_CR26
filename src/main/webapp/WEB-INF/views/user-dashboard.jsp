<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Dashboard</title>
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
            max-width: 800px;
            margin: 0 auto;
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }
        h1 {
            text-align: center;
            color: #333;
            margin-bottom: 40px;
        }
        .dashboard-cards {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
        }
        .card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 40px;
            border-radius: 10px;
            text-align: center;
            text-decoration: none;
            color: white;
            transition: transform 0.3s;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        .card:hover {
            transform: translateY(-5px);
        }
        .card-icon {
            font-size: 48px;
            margin-bottom: 20px;
        }
        .card h3 {
            font-size: 24px;
            margin-bottom: 10px;
        }
        .card p {
            font-size: 14px;
            opacity: 0.9;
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
    <h1>User Dashboard</h1>

    <div class="dashboard-cards">
        <a href="${pageContext.request.contextPath}/user/my-bookings" class="card">
            <div class="card-icon">📋</div>
            <h3>My Bookings</h3>
            <p>View and manage your flight bookings</p>
        </a>

        <a href="${pageContext.request.contextPath}/" class="card">
            <div class="card-icon">🔍</div>
            <h3>Search Flights</h3>
            <p>Search and book new flights</p>
        </a>
    </div>
</div>
</body>
</html>
