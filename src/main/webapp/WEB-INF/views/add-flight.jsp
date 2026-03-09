<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Flight</title>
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
            max-width: 700px;
            margin: 20px auto;
        }
        h1 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
            font-size: 32px;
        }
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 20px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group.full-width {
            grid-column: 1 / -1;
        }
        label {
            display: block;
            margin-bottom: 8px;
            color: #555;
            font-weight: bold;
            font-size: 14px;
        }
        label .required {
            color: red;
        }
        input[type="text"],
        input[type="number"] {
            width: 100%;
            padding: 12px;
            border: 2px solid #ddd;
            border-radius: 8px;
            font-size: 14px;
            transition: border-color 0.3s;
        }
        input:focus {
            outline: none;
            border-color: #667eea;
        }
        .error {
            color: #e74c3c;
            font-size: 13px;
            margin-top: 5px;
            display: block;
        }
        .error-message {
            background: #f8d7da;
            color: #721c24;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
            border: 1px solid #f5c6cb;
        }
        .success-message {
            background: #d4edda;
            color: #155724;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
            border: 1px solid #c3e6cb;
        }
        .btn {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 10px;
            transition: all 0.3s;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
        }
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.6);
        }
        .back-link {
            text-align: center;
            margin-top: 20px;
        }
        .back-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: bold;
        }
        .back-link a:hover {
            text-decoration: underline;
        }
        .hint {
            font-size: 12px;
            color: #888;
            margin-top: 5px;
        }
    </style>
</head>
<body>
<div class="container">
    <h1> Add New Flight</h1>

    <c:if test="${not empty errorMessage}">
        <div class="error-message"> ${errorMessage}</div>
    </c:if>

    <c:if test="${not empty successMessage}">
        <div class="success-message"> ${successMessage}</div>
    </c:if>

    <%--@elvariable id="flight" type="com.flight.model.Flight"--%>
    <form:form method="POST" action="${pageContext.request.contextPath}/admin/add-flight" modelAttribute="flight">

        <div class="form-group">
            <label>Flight Number <span class="required">*</span></label>
            <form:input path="flightNumber" placeholder="e.g., AI101" maxlength="10" />
            <form:errors path="flightNumber" cssClass="error" />
        </div>

        <div class="form-row">
            <div class="form-group">
                <label>Source <span class="required">*</span></label>
                <form:input path="source" placeholder="e.g., Delhi" />
                <form:errors path="source" cssClass="error" />
            </div>

            <div class="form-group">
                <label>Destination <span class="required">*</span></label>
                <form:input path="destination" placeholder="e.g., Mumbai" />
                <form:errors path="destination" cssClass="error" />
            </div>
        </div>

        <div class="form-row">
            <div class="form-group">
                <label>Departure Time <span class="required">*</span></label>
                <form:input path="departureTime" placeholder="yyyy-MM-dd HH:mm" />
                <p class="hint">Format: 2025-01-25 10:30</p>
                <form:errors path="departureTime" cssClass="error" />
            </div>

            <div class="form-group">
                <label>Arrival Time <span class="required">*</span></label>
                <form:input path="arrivalTime" placeholder="yyyy-MM-dd HH:mm" />
                <p class="hint">Format: 2025-01-25 13:30</p>
                <form:errors path="arrivalTime" cssClass="error" />
            </div>
        </div>

        <div class="form-row">
            <div class="form-group">
                <label>Capacity <span class="required">*</span></label>
                <form:input type="number" path="capacity" placeholder="e.g., 180" min="1" />
                <form:errors path="capacity" cssClass="error" />
            </div>

            <div class="form-group">
                <label>Price Per Seat (₹) <span class="required">*</span></label>
                <form:input type="number" step="0.01" path="pricePerSeat" placeholder="e.g., 5000.00" min="1" />
                <form:errors path="pricePerSeat" cssClass="error" />
            </div>
        </div>

        <button type="submit" class="btn">➕ Add Flight</button>
    </form:form>

    <div class="back-link">
        <a href="${pageContext.request.contextPath}/admin/dashboard">← Back to Dashboard</a>
    </div>
</div>
</body>
</html>
