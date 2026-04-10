<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>NGO Complaint | Citizen Panel</title>
  <link rel="stylesheet" href="CSS/citizen_ngocomplain.css">
</head>
<body>

<div class="layout">


  <!-- Main Content -->
  <div class="content">

    <h2 class="page-title">📢 Register NGO Complaint</h2>

    <!-- Success Message -->
    <%
      String success = request.getParameter("success");
      if (success != null) {
    %>
      <p class="success-msg">Complaint submitted successfully!</p>
    <% } %>

    <!-- Complaint Form -->
    <form 
      action="CitizenNGOComplaintServlet" 
      method="post" 
      enctype="multipart/form-data"
      class="complaint-form">

      <label>Complaint Type</label>
      <select name="complaintType" required>
        <option value="">-- Select Type --</option>
        <option>Injured Animal</option>
        <option>Street Animal Issue</option>
        <option>Animal Abuse</option>
        <option>Disease Spread</option>
        <option>Other</option>
      </select>

      <label>Location</label>
      <input type="text" name="location" placeholder="Enter location" required>

      <label>Complaint Description</label>
      <textarea name="description" placeholder="Describe the issue in detail" required></textarea>

      <label>Upload Image (Optional)</label>
      <input type="file" name="complaintImage" accept="image/*">

      <button type="submit" class="submit-btn">Submit Complaint</button>

    </form>

  </div>

</div>

</body>
</html>
