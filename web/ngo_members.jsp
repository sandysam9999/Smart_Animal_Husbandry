<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>

<%
    // Example member class — replace with DB values
    class Member {
        int id;
        String name;
        String role;
        String phone;
        String status;

        Member(int id, String n, String r, String p, String s) {
            this.id = id; this.name = n; this.role = r; 
            this.phone = p; this.status = s;
        }
    }

    List<Member> members = new ArrayList<>();
    members.add(new Member(1, "Amit Sharma", "Field Worker", "9876543210", "Active"));
    members.add(new Member(2, "Priya Verma", "Coordinator", "9823459012", "Active"));
    members.add(new Member(3, "Rahul Singh", "Volunteer", "9901122334", "Inactive"));
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>NGO Members - Smart Animal Husbandry</title>
    <link rel="stylesheet" href="CSS/ngo_members.css">
</head>
<body>

<header>
    <h1>👥 NGO Members Management</h1>
</header>

<main>

    <div class="top-actions">
        <button class="add-btn" onclick="openForm()">➕ Add Member</button>
    </div>

    <!-- Members Table -->
    <table class="members-table">
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Role</th>
                <th>Phone</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
        </thead>

        <tbody>
        <% for(Member m : members) { %>
        <tr>
            <td><%= m.id %></td>
            <td><%= m.name %></td>
            <td><%= m.role %></td>
            <td><%= m.phone %></td>

            <td>
                <span class="status <%= m.status.toLowerCase() %>">
                    <%= m.status %>
                </span>
            </td>

            <td class="actions">

                <!-- Edit Button -->
                <button 
                    class="edit-btn"
                    onclick="editMember('<%= m.id %>', '<%= m.name %>', '<%= m.role %>', '<%= m.phone %>', '<%= m.status %>')">
                    Edit
                </button>

                <!-- Delete -->
                <form action="NGODeleteMember" method="post" class="inline-form">
                    <input type="hidden" name="id" value="<%= m.id %>">
                    <button class="delete-btn" type="submit">Delete</button>
                </form>

            </td>
        </tr>
        <% } %>
        </tbody>

    </table>

</main>

<!-- Add/Edit Member Modal -->
<div class="form-popup" id="memberForm">
    <form action="NGOAddOrUpdateMember" method="post" class="form-container">

        <h2 id="formTitle">Add Member</h2>

        <input type="hidden" name="id" id="memberId">

        <label>Name:</label>
        <input type="text" name="name" id="memberName" required>

        <label>Role:</label>
        <input type="text" name="role" id="memberRole" required>

        <label>Phone:</label>
        <input type="text" name="phone" id="memberPhone" required>

        <label>Status:</label>
        <select name="status" id="memberStatus" required>
            <option>Active</option>
            <option>Inactive</option>
        </select>

        <button type="submit" class="submit-btn">Save Member</button>
        <button type="button" class="cancel-btn" onclick="closeForm()">Cancel</button>
    </form>
</div>

<script>
function openForm() {
    document.getElementById("formTitle").innerText = "Add Member";
    document.getElementById("memberId").value = "";
    document.getElementById("memberName").value = "";
    document.getElementById("memberRole").value = "";
    document.getElementById("memberPhone").value = "";
    document.getElementById("memberStatus").value = "Active";
    document.getElementById("memberForm").style.display = "block";
}

function closeForm() {
    document.getElementById("memberForm").style.display = "none";
}

function editMember(id, name, role, phone, status) {
    document.getElementById("formTitle").innerText = "Edit Member";
    document.getElementById("memberId").value = id;
    document.getElementById("memberName").value = name;
    document.getElementById("memberRole").value = role;
    document.getElementById("memberPhone").value = phone;
    document.getElementById("memberStatus").value = status;
    document.getElementById("memberForm").style.display = "block";
}
</script>

</body>
</html>
