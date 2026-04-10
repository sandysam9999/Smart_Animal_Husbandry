<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="DTO.VetAppointmentDTO" %>

<%
    List<VetAppointmentDTO> list =
        (List<VetAppointmentDTO>) request.getAttribute("appointmentList");

    if (list == null) list = new ArrayList<>();
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Appointments | Farmer</title>
    <link rel="stylesheet" href="CSS/farmer_appointment.css">
</head>
<body>
<h1 style="color:red;">THIS IS NEW DYNAMIC JSP</h1>

<h2>📋 My Veterinary Appointments</h2>

<table border="1" width="100%">
    <tr>
        <th>ID</th>
        <th>Animal</th>
        <th>Date</th>
        <th>Status</th>
    </tr>

<% if (list.isEmpty()) { %>
    <tr>
        <td colspan="4" align="center">No appointments found</td>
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

</table>

</body>
</html>
