<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>

<%
    // Example complaint model (replace with DB data)
    class Complaint {
        int id;
        String userName;
        String type;
        String description;
        String date;
        String status;

        Complaint(int id, String u, String t, String d, String dt, String s) {
            this.id=id; this.userName=u; this.type=t; 
            this.description=d; this.date=dt; this.status=s;
        }
    }

    List<Complaint> complaints = new ArrayList<>();
    complaints.add(new Complaint(1,"Ramesh (Farmer)","Injured Animal","Cow injured near field","2025-01-10","Pending"));
    complaints.add(new Complaint(2,"Priya (Citizen)","Street Dog Issue","Dog bleeding near colony","2025-01-11","Approved"));
    complaints.add(new Complaint(3,"Suresh (Farmer)","Disease Spread","Goats showing infection symptoms","2025-01-12","Pending"));
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>NGO Complaints - Smart Animal Husbandry</title>
    <link rel="stylesheet" href="CSS/ngo_complaint.css">
</head>
<body>

<header>
    <h1>📢 Citizen & Farmer Complaints</h1>
</header>

<main>

    <table class="complaint-table">
        <thead>
            <tr>
                <th>ID</th>
                <th>User</th>
                <th>Type</th>
                <th>Description</th>
                <th>Date</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
        </thead>

        <tbody>
        <% for(Complaint c : complaints) { %>
            <tr>
                <td><%= c.id %></td>
                <td><%= c.userName %></td>
                <td><%= c.type %></td>
                <td><%= c.description %></td>
                <td><%= c.date %></td>

                <td>
                    <span class="status <%= c.status.toLowerCase() %>">
                        <%= c.status %>
                    </span>
                </td>

                <td class="actions">

                    <form action="NGOApproveComplaint" method="post">
                        <input type="hidden" name="id" value="<%= c.id %>">
                        <button class="approve-btn" type="submit">Approve</button>
                    </form>

                    <form action="NGORejectComplaint" method="post">
                        <input type="hidden" name="id" value="<%= c.id %>">
                        <button class="reject-btn" type="submit">Reject</button>
                    </form>

                    <form action="NGOMarkResolved" method="post">
                        <input type="hidden" name="id" value="<%= c.id %>">
                        <button class="resolve-btn" type="submit">Resolve</button>
                    </form>

                </td>

            </tr>
        <% } %>
        </tbody>
    </table>

</main>

</body>
</html>
