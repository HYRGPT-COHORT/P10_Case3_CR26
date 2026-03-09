<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Flight Reservation System - Home</title>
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
        }
        .container {
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            width: 500px;
        }
        h1 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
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
        input[type="text"] {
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
        .btn {
            width: 100%;
            padding: 12px;
            background: #667eea;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            margin-top: 10px;
        }
        .btn:hover {
            background: #5568d3;
        }
        .links {
            text-align: center;
            margin-top: 20px;
        }
        .links a {
            color: #667eea;
            text-decoration: none;
            margin: 0 10px;
        }
        .links a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Flight Reservation System</h1>

    <h2 style="text-align: center; margin-bottom: 20px; color: #666;">Search Flights</h2>

    <%--@elvariable id="searchFlightForm" type=""--%>
    <form:form method="POST" action="${pageContext.request.contextPath}/search-flights" modelAttribute="searchFlightForm">

        <div class="form-group">
            <label>Source:</label>
            <form:input path="source" placeholder="Enter source city" />
            <form:errors path="source" cssClass="error" />
        </div>

        <div class="form-group">
            <label>Destination:</label>
            <form:input path="destination" placeholder="Enter destination city" />
            <form:errors path="destination" cssClass="error" />
        </div>

        <button type="submit" class="btn">Search Flights</button>
    </form:form>


    <div class="links">
        <c:choose>
            <c:when test="${empty sessionScope.loggedInUser}">
                <a href="${pageContext.request.contextPath}/signup">Sign Up</a> |
                <a href="${pageContext.request.contextPath}/login">Login</a>
            </c:when>
            <c:otherwise>
                <p style="margin-bottom: 10px; color: #333;">
                </p>
                <a href="${pageContext.request.contextPath}/logout">Logout</a>
            </c:otherwise>
        </c:choose>
    </div>


</div>
</body>
</html>
