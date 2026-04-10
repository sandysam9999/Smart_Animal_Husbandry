<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Farmer Dashboard - Smart Animal Husbandry</title>
  <link rel="stylesheet" href="CSS/dashboard.css" />
  <link rel="icon" href="assets/logo.png" type="image/png" />
</head>
<body class="semi-dark-theme">

  <!-- Header -->
  <header class="dashboard-header">
    <div class="container header-content">
      <img src="assets/logo.png" alt="Gram Panchayat Logo" class="logo" />
      <h1>Smart Animal Husbandry</h1>
    </div>
  </header>

  <!-- Layout Container -->
  <div class="dashboard-container">
    
    <!-- Sidebar -->
    <aside class="sidebar">
      <ul>
        <li><a href="FarmerVetBookingServlet?farmerName=Ramesh" target="mainframe">Vetniarny</a></li>
        <li><a href="farmer_inventory.jsp" target="mainframe">Inventory</a></li>
        <li><a href="farmer_animal.jsp" target="mainframe">Animals</a></li>
        <li><a href="farmer_medicalrecord.jsp" target="mainframe">Medical Records</a></li>
        <li><a href="farmer_appointment.jsp" target="mainframe">Appointments</a></li>

        <li><a href="home.html">Logout</a></li>
      </ul>
    </aside>

    <!-- Main iframe -->
    <main class="main-content">
      <iframe name="mainframe" src="farmer_welcome.jsp" frameborder="0"></iframe>
    </main>
  </div>

  <!-- Footer -->
  <footer   class="footer">
    <div class="container">
      <p>&copy; 2025 Smart Animal Husbandry | Designed for Rural Governance</p>
    </div>
  </footer>

</body>
</html>