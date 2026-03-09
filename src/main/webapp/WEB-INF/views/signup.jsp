<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<!DOCTYPE html>
<html>
<head>
  <title>Sign Up - Flight Reservation</title>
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
      width: 450px;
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
    input[type="text"],
    input[type="email"],
    input[type="password"],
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
    .error-message {
      background: #f8d7da;
      color: #721c24;
      padding: 10px;
      border-radius: 5px;
      margin-bottom: 20px;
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
    }
    .links a:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>
<div class="container">
  <h1>Create Account</h1>

  <!-- Show error message if email already exists -->
  <c:if test="${not empty errorMessage}">
    <div class="error-message">${errorMessage}</div>
  </c:if>

  <%--@elvariable id="signupForm" type=""--%>
  <form:form method="POST" action="${pageContext.request.contextPath}/signup" modelAttribute="signupForm">

    <div class="form-group">
      <label>Email:</label>
      <form:input path="email" type="email" placeholder="Enter your email" />
      <form:errors path="email" cssClass="error" />
    </div>

    <div class="form-group">
      <label>Password:</label>
      <form:password path="password" placeholder="Enter password" />
      <form:errors path="password" cssClass="error" />
    </div>

    <div class="form-group">
      <label>Role:</label>
      <form:select path="role">
        <form:option value="">-- Select Role --</form:option>
        <form:option value="User">User</form:option>
        <form:option value="Admin">Admin</form:option>
      </form:select>
      <form:errors path="role" cssClass="error" />
    </div>

    <button type="submit" class="btn">Sign Up</button>
  </form:form>

  <div class="links">
    Already have an account? <a href="${pageContext.request.contextPath}/login">Login here</a>
  </div>
</div>
</body>
</html>
