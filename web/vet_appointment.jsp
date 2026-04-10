<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="DTO.VetAppointmentDTO" %>

<%
    List<VetAppointmentDTO> list =
        (List<VetAppointmentDTO>) request.getAttribute("appointmentList");

    if (list == null) {
        list = new ArrayList<>();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Vet Appointments | Smart Animal Husbandry</title>
    <link rel="stylesheet" href="CSS/vet_appointment.css">
</head>

<body>

<header>
    <h1>📅 Appointment Management</h1>
</header>

<main>

    <table class="appointment-table">
        <thead>
            <tr>
                <th>ID</th>
                <th>Animal</th>
                <th>Farmer</th>
                <th>Date</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
        </thead>

        <tbody>
        <% if (list.isEmpty()) { %>
            <tr>
                <td colspan="6" style="text-align:center; color:#aaa;">
                    No appointments found
                </td>
            </tr>
        <% } else { %>

        <% for (VetAppointmentDTO ap : list) { %>
            <tr>
                <td><%= ap.getId() %></td>
                <td><%= ap.getAnimalType() %></td>
                <td><%= ap.getFarmerName() %></td>
                <td><%= ap.getDate() %></td>

                <td>
                    <span class="status <%= ap.getStatus().toLowerCase() %>">
                        <%= ap.getStatus() %>
                    </span>
                </td>

                <td>
                    <% if ("Pending".equalsIgnoreCase(ap.getStatus())) { %>

                        <form action="VetApproveController" method="post" class="inline-form">
                            <input type="hidden" name="id" value="<%= ap.getId() %>">
                            <button type="submit" class="approve-btn">Approve</button>
                        </form>

                        <form action="VetRejectController" method="post" class="inline-form">
                            <input type="hidden" name="id" value="<%= ap.getId() %>">
                            <button type="submit" class="reject-btn">Reject</button>
                        </form>

                    <% } else { %>
                        <span style="color:#888;">No Action</span>
                    <% } %>
                </td>
            </tr>
        <% } %>

        <% } %>
        </tbody>
    </table>

</main>

</body>
</html>
