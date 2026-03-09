<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
  <title>My Bookings</title>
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
      max-width: 1200px;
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
    .success-message {
      background: #d4edda;
      color: #155724;
      padding: 10px;
      border-radius: 5px;
      margin-bottom: 20px;
    }
    .no-bookings {
      text-align: center;
      padding: 60px 20px;
      color: #999;
    }
    .no-bookings p {
      font-size: 18px;
      margin-bottom: 20px;
    }
    .booking-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      margin-bottom: 20px;
      background: #f9f9f9;
    }
    .booking-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 15px;
      padding-bottom: 15px;
      border-bottom: 2px solid #667eea;
    }
    .booking-id {
      font-size: 20px;
      font-weight: bold;
      color: #667eea;
    }
    .booking-status {
      padding: 5px 15px;
      border-radius: 20px;
      font-weight: bold;
      font-size: 14px;
    }
    .status-confirmed {
      background: #d4edda;
      color: #155724;
    }
    .status-cancelled {
      background: #f8d7da;
      color: #721c24;
    }
    .booking-details {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 15px;
      margin-bottom: 15px;
    }
    .detail-item {
      display: flex;
      flex-direction: column;
    }
    .detail-label {
      font-size: 12px;
      color: #666;
      margin-bottom: 5px;
    }
    .detail-value {
      font-size: 16px;
      color: #333;
      font-weight: 500;
    }
    .booking-actions {
      display: flex;
      gap: 10px;
    }
    .btn {
      padding: 10px 20px;
      border: none;
      border-radius: 5px;
      cursor: pointer;
      text-decoration: none;
      display: inline-block;
      font-size: 14px;
    }
    .btn-view {
      background: #28a745;
      color: white;
    }
    .btn-view:hover {
      background: #218838;
    }
    .btn-cancel {
      background: #dc3545;
      color: white;
    }
    .btn-cancel:hover {
      background: #c82333;
    }
    .btn-cancel:disabled {
      background: #ccc;
      cursor: not-allowed;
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
    <h1>My Bookings</h1>
    <a href="${pageContext.request.contextPath}/user/dashboard" class="back-link">← Dashboard</a>
  </div>

  <c:if test="${not empty successMessage}">
    <div class="success-message">${successMessage}</div>
  </c:if>

  <c:choose>
    <c:when test="${empty bookings}">
      <div class="no-bookings">
        <p>You have no bookings yet.</p>
        <a href="${pageContext.request.contextPath}/" class="btn btn-view">Search Flights</a>
      </div>
    </c:when>
    <c:otherwise>
      <c:forEach items="${bookings}" var="booking">
        <div class="booking-card">
          <div class="booking-header">
            <div class="booking-id">Booking #${booking.bookingId}</div>
            <div class="booking-status ${booking.status == 'CONFIRMED' ? 'status-confirmed' : 'status-cancelled'}">
                ${booking.status}
            </div>
          </div>

          <div class="booking-details">
            <div class="detail-item">
              <span class="detail-label">Flight Number</span>
              <span class="detail-value">${booking.flightNumber}</span>
            </div>
            <div class="detail-item">
              <span class="detail-label">Route</span>
              <span class="detail-value">${booking.source} → ${booking.destination}</span>
            </div>
            <div class="detail-item">
              <span class="detail-label">Journey Date</span>
              <span class="detail-value">
                                    <fmt:formatDate value="${booking.journeyDate}" pattern="dd-MMM-yyyy" />
                                </span>
            </div>
            <div class="detail-item">
              <span class="detail-label">Passengers</span>
              <span class="detail-value">${booking.seats}</span>
            </div>
            <div class="detail-item">
              <span class="detail-label">Total Amount</span>
              <span class="detail-value">₹${booking.totalPrice}</span>
            </div>
            <div class="detail-item">
              <span class="detail-label">Booking Date</span>
              <span class="detail-value">
                                    <fmt:formatDate value="${booking.bookingDate}" pattern="dd-MMM-yyyy" />
                                </span>
            </div>
          </div>

          <div class="booking-actions">
            <a href="${pageContext.request.contextPath}/user/view-tickets?bookingId=${booking.bookingId}"
               class="btn btn-view">View Tickets</a>

            <c:if test="${booking.status == 'CONFIRMED'}">
              <form method="POST"
                    action="${pageContext.request.contextPath}/user/cancel-booking?bookingId=${booking.bookingId}"
                    style="display: inline;"
                    onsubmit="return confirm('Are you sure you want to cancel this booking?');">
                <button type="submit" class="btn btn-cancel">Cancel Booking</button>
              </form>
            </c:if>
            <c:if test="${booking.status == 'CANCELLED'}">
              <button class="btn btn-cancel" disabled>Cancelled</button>
            </c:if>
          </div>
        </div>
      </c:forEach>
    </c:otherwise>
  </c:choose>
</div>
</body>
</html>
