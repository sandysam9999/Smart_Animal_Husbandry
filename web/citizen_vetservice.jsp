<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="DTO.VetAppointmentDTO" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Farmer Vet Booking - Smart Animal Husbandry</title>
  <link rel="stylesheet" href="CSS/farmer_vetservices.css">
</head>
<body>

<header>
  <h1>🐄 Smart Animal Husbandry</h1>
  <p>Farmer Panel • Veterinary Service Booking</p>
</header>

<main>

<!-- ================= BOOKING FORM ================= -->
<section class="add-booking">
  <h2>Book a Veterinary Appointment</h2>

  <form action="FarmerVetBookingServlet" method="post">
    <div class="form-row">
      <div class="form-group">
        <label>Farmer Name</label>
        <input type="text" name="farmerName" required>
      </div>
      <div class="form-group">
        <label>Contact</label>
        <input type="tel" name="contact" required>
      </div>
    </div>

    <div class="form-row">
      <div class="form-group">
        <label>Animal Type</label>
        <select name="animalType" required>
          <option>Cow</option>
          <option>Goat</option>
          <option>Buffalo</option>
          <option>Dog</option>
          <option>Sheep</option>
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
    </div>

    <div class="form-group">
      <label>Select Vet</label>
      <select name="vet" required>
        <option>Dr. Sharma</option>
        <option>Dr. Verma</option>
        <option>Dr. Nair</option>
      </select>
    </div>

    <button type="submit" class="btn submit">Submit Booking</button>
  </form>
</section>

<!-- ================= MY APPOINTMENTS ================= -->
<section class="booking-section">
  <h2>📋 My Appointments</h2>

  <table class="booking-table">
    <thead>
      <tr>
        <th>ID</th>
        <th>Animal</th>
        <th>Date</th>
        <th>Status</th>
      </tr>
    </thead>

    <tbody>
    <%
        List<VetAppointmentDTO> list =
            (List<VetAppointmentDTO>) request.getAttribute("appointmentList");

        if (list == null || list.isEmpty()) {
    %>
        <tr>
          <td colspan="4" style="text-align:center;">No appointments found</td>
        </tr>
    <%
        } else {
            for (VetAppointmentDTO ap : list) {
    %>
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
    <%
            }
        }
    %>
    </tbody>
  </table>
</section>

</main>

<footer>
  <p>© 2025 Smart Animal Husbandry | Farmer Panel</p>
</footer>

</body>
</html>
