<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Citizen Login | Smart Animal Husbandry System</title>
  <link rel="stylesheet" href="CSS/login.css">
</head>

<body>

  <div class="login-container">
    <h2>Citizen Login</h2>

    <!-- Optional: Display login error message -->
    <%
        String error = request.getParameter("error");
        if(error != null){
    %>
        <p style="color: red; text-align:center; margin-bottom:10px;">
            Invalid Email or Password!
        </p>
    <% } %>

    <!-- Login Form -->
    <form action="CitizenLoginChecker" method="POST">

      <div class="input-group">
        <label for="email">Email</label>
        <input 
            type="email" 
            id="email" 
            name="email" 
            placeholder="Enter your email"
            required>
      </div>

      <div class="input-group">
        <label for="password">Password</label>
        <input 
            type="password" 
            id="password" 
            name="password" 
            placeholder="Enter your password"
            required>
      </div>

      <button type="submit" class="login-btn">Login</button>

      <div class="extra-links">
        <p>New User? <a href="people_registration.jsp">Register Here</a></p>
      </div>

    </form>
  </div>

</body>
</html>
