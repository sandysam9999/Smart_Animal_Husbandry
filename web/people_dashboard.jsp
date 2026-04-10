<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Citizen Dashboard - Smart Animal Husbandry</title>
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
          <li><a href="citizen_welcome.jsp" target="mainframe">Dashboard</a></li>
        <li><a href="citizen_ngocomplain.jsp" target="mainframe">NGO Complain</a></li>
        <li><a href="citizen_vetservice.jsp" target="mainframe">Veterinary Service</a></li>
        <li><a href="home.html">Logout</a></li>
      </ul>
    </aside>

    <!-- Main iframe -->
    <main class="main-content">
      <iframe name="mainframe" src="citizen_welcome.jsp" frameborder="0"></iframe>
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