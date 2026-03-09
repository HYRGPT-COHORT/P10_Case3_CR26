<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head><%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Admin Dashboard</title>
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
                display: flex;
                justify-content: center;
                align-items: center;
                padding: 20px;
            }
            .container {
                background: white;
                padding: 50px;
                border-radius: 15px;
                box-shadow: 0 15px 35px rgba(0,0,0,0.3);
                width: 100%;
                max-width: 500px;
                text-align: center;
            }
            h1 {
                color: #333;
                margin-bottom: 10px;
                font-size: 32px;
            }
            .welcome {
                color: #666;
                margin-bottom: 40px;
                font-size: 18px;
            }
            .welcome strong {
                color: #667eea;
            }
            .menu {
                display: flex;
                flex-direction: column;
                gap: 20px;
            }
            .btn {
                padding: 18px;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                color: white;
                text-decoration: none;
                border-radius: 8px;
                font-size: 18px;
                font-weight: bold;
                transition: all 0.3s;
                display: block;
                box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
            }
            .btn:hover {
                transform: translateY(-3px);
                box-shadow: 0 6px 20px rgba(102, 126, 234, 0.6);
            }
            .logout-btn {
                background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%);
                margin-top: 10px;
                box-shadow: 0 4px 15px rgba(231, 76, 60, 0.4);
            }
            .logout-btn:hover {
                box-shadow: 0 6px 20px rgba(231, 76, 60, 0.6);
            }
            .icon {
                margin-right: 10px;
            }
        </style>
    </head>
    <body>
    <div class="container">
        <h1>Admin Dashboard</h1>
        <p class="welcome">Welcome, <strong>${sessionScope.loggedInUser.email}</strong>!</p>

        <div class="menu">
            <a href="${pageContext.request.contextPath}/admin/add-flight" class="btn">
                <span class="icon">️</span> Add New Flight
            </a>
            <a href="${pageContext.request.contextPath}/admin/view-flights" class="btn">
                <span class="icon"></span> View Flights
            </a>
            <a href="${pageContext.request.contextPath}/logout" class="btn logout-btn">
                <span class="icon"></span> Logout
            </a>
        </div>
    </div>
    </body>
    </html>

    <title>Title</title>
</head>
<body>

</body>
</html>
