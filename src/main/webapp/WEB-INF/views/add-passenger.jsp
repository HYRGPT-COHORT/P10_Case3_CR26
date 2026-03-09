<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<!DOCTYPE html>
<html>
<head>
  <title>Add Passenger Details</title>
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
      max-width: 600px;
      margin: 0 auto;
      background: white;
      padding: 30px;
      border-radius: 10px;
      box-shadow: 0 10px 25px rgba(0,0,0,0.2);
    }
    h1 {
      color: #333;
      margin-bottom: 10px;
    }
    .progress {
      color: #667eea;
      font-size: 16px;
      margin-bottom: 20px;
    }
    .flight-info {
      background: #f5f5f5;
      padding: 15px;
      border-radius: 5px;
      margin-bottom: 30px;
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
    input[type="text"],
    input[type="number"],
    select {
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
  </style>
</head>
<body>
<div class="container">
  <h1>Add Passenger Details</h1>

  <div class="progress">
    <strong>Passenger ${currentPassengerNumber} of ${totalPassengers}</strong>
  </div>

  <div class="flight-info">
    <p><strong>Flight:</strong> ${flight.flightNumber}</p>
    <p><strong>Route:</strong> ${flight.source} → ${flight.destination}</p>
  </div>

  <%--@elvariable id="passengerForm" type=""--%>
  <form:form method="POST" action="${pageContext.request.contextPath}/booking/add-passenger" modelAttribute="passengerForm">


    <div class="form-group">
      <label>Passenger Name:</label>
      <form:input path="passengerName" placeholder="Enter full name" />
      <form:errors path="passengerName" cssClass="error" />
    </div>


    <div class="form-group">
      <label>Age:</label>
      <form:input path="passengerAge" type="number" min="1" max="120" />
      <form:errors path="passengerAge" cssClass="error" />
    </div>


    <div class="form-group">
      <label>Gender:</label>
      <form:select path="passengerGender">
        <form:option value="">-- Select Gender --</form:option>
        <form:option value="Male">Male</form:option>
        <form:option value="Female">Female</form:option>
        <form:option value="Other">Other</form:option>
      </form:select>
      <form:errors path="passengerGender" cssClass="error" />
    </div>


    <button type="submit" class="btn">
      <c:choose>
        <c:when test="${currentPassengerNumber == totalPassengers}">
          Complete Booking
        </c:when>
        <c:otherwise>
          Add Next Passenger
        </c:otherwise>
      </c:choose>
    </button>
  </form:form>
</div>
</body>
</html>
