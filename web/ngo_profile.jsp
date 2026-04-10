<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    // Example — Replace with your actual session or DB data
    String ngoName  = "Animal Welfare Trust";
    String headName = "Priya Sharma";
    String email    = "ngo@support.org";
    String phone    = "9876543210";
    String address  = "Pune, Maharashtra";
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>NGO Profile - Smart Animal Husbandry</title>
    <link rel="stylesheet" href="CSS/ngo_profile.css">
</head>
<body>

<header>
    <h1>🏢 NGO Profile</h1>
</header>

<main>

    <div class="profile-container">

        <h2>Organization Details</h2>

        <form action="NGOUpdateProfile" method="post" class="profile-form">

            <label>NGO Name</label>
            <input type="text" name="ngoName" value="<%= ngoName %>" required>

            <label>Head / Incharge Name</label>
            <input type="text" name="headName" value="<%= headName %>" required>

            <label>Email Address</label>
            <input type="email" name="email" value="<%= email %>" required>

            <label>Phone Number</label>
            <input type="text" name="phone" value="<%= phone %>" required>

            <label>Organization Address</label>
            <textarea name="address" required><%= address %></textarea>

            <h3>Change Password (Optional)</h3>

            <label>Old Password</label>
            <input type="password" name="oldPassword">

            <label>New Password</label>
            <input type="password" name="newPassword">

            <label>Confirm New Password</label>
            <input type="password" name="confirmPassword">

            <button type="submit" class="save-btn">Save Changes</button>
        </form>

    </div>

</main>

</body>
</html>
