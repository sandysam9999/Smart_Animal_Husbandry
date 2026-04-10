<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="DTO.VetAppointmentDTO" %>

<%
    List<VetAppointmentDTO> list =
        (List<VetAppointmentDTO>) request.getAttribute("appointmentList");
    if (list == null) list = new ArrayList<>();
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Farmer Vet Booking - Smart Animal Husbandry</title>
  <link rel="stylesheet" href="CSS/farmer_vetservices.css">
</head>
<body>

<header class="page-header">
  <h1>🐄 Smart Animal Husbandry</h1>
  <p>Farmer Panel • Veterinary Booking</p>
</header>

<main class="page-content">

  <!-- ================= BOOK APPOINTMENT CARD ================= -->
  <div class="card">
    <h2 class="card-title">Book Veterinary Appointment</h2>

    <form action="FarmerVetBookingServlet" method="post" class="booking-form">
      <input type="hidden" name="farmerName" value="Ramesh">

      <div class="form-row">
        <div class="form-group">
          <label>Contact</label>
          <input type="text" name="contact" required>
        </div>

        <div class="form-group">
          <label>Animal Type</label>
          <select name="animalType" required>
            <option>Cow</option>
            <option>Goat</option>
            <option>Buffalo</option>
            <option>Dog</option>
          </select>
        </div>

        <div class="form-group">
          <label>Symptoms</label>
          <input type="text" name="symptoms" required>
        </div>
      </div>

      <div class="form-row">
        <div class="form-group">
          <label>Date</label>
          <input type="date" name="date" required>
        </div>

        <div class="form-group">
          <label>Time</label>
          <input type="time" name="time" required>
        </div>

        <div class="form-group">
          <label>Vet</label>
          <select name="vet" required>
            <option>Dr. Sharma</option>
            <option>Dr. Verma</option>
            <option>Dr. Nair</option>
          </select>
        </div>
      </div>

      <button type="submit" class="btn-primary">Book Appointment</button>
    </form>
  </div>

  <!-- ================= MY APPOINTMENTS CARD ================= -->
  <div class="card">
    <h2 class="card-title">📋 My Appointments</h2>

    <table class="styled-table">
      <thead>
        <tr>
          <th>ID</th>
          <th>Animal</th>
          <th>Date</th>
          <th>Status</th>
        </tr>
      </thead>

      <tbody>
      <% if (list.isEmpty()) { %>
        <tr>
          <td colspan="4" class="no-data">No appointments found</td>
        </tr>
      <% } else {
           for (VetAppointmentDTO ap : list) { %>
        <tr>
          <td><%= ap.getId() %></td>
          <td><%= ap.getAnimalType() %></td>
          <td><%= ap.getDate() %></td>
          <td>
            <span class="status <%= ap.getStatus().toLowerCase() %>">
              <%= ap.getStatus() %>
            </span>
          </td>
        </tr>
      <% } } %>
      </tbody>
    </table>
  </div>

</main>

<footer class="page-footer">
  © 2025 Smart Animal Husbandry | Farmer Panel
</footer>

</body>
</html>
