<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Farmer Registration | Smart Animal Husbandry System</title>
  <link rel="stylesheet" href="CSS/registration.css" />
</head>
<body>
  <div class="page-wrap">
    <header class="site-header">
      <div class="logo">? SAHS ? Farmer Registration</div>
      <nav class="top-nav">
        <a href="index.html">Home</a>
        <a href="login.html">Login</a>
      </nav>
    </header>

    <main class="card">
      <h1>Register as Farmer</h1>
      <p class="subtitle">Join the platform to manage livestock, consult vets and access welfare programs.</p>

      <form class="form" action="FarmerRegisterChecker" method="post">
        <div class="row">
          <div class="col">
            <label for="fullname">Full Name<span class="req">*</span></label>
            <input id="fullname" name="fullname" type="text" required placeholder="e.g. Suresh Kumar" />
          </div>
          <div class="col">
            <label for="gender">Gender</label>
            <select id="gender" name="gender">
              <option value="">Select</option>
              <option>Male</option>
              <option>Female</option>
              <option>Other</option>
            </select>
          </div>
        </div>

        <div class="row">
          <div class="col">
            <label for="email">Email<span class="req">*</span></label>
            <input id="email" name="email" type="email" required placeholder="you@example.com" />
          </div>
          <div class="col">
            <label for="phone">Mobile<span class="req">*</span></label>
            <input id="phone" name="mobile" type="tel" pattern="[0-9]{10,15}" required placeholder="+91xxxxxxxxxx" />
          </div>
        </div>

        <div class="row">
          <div class="col">
            <label for="village">Village<span class="req">*</span></label>
            <input id="village" name="village" type="text" required placeholder="e.g. Rampur" />
          </div>
          <div class="col">
            <label for="district">District<span class="req">*</span></label>
            <input id="district" name="district" type="text" required placeholder="e.g. Pune" />
          </div>
        </div>

        <label for="address">Full Address<span class="req">*</span></label>
        <textarea id="address" name="fulladdress" rows="3" required placeholder="Street, City, State, PIN"></textarea>

        <div class="row small-gap">
          <div class="col">
            <label for="password">Password<span class="req">*</span></label>
            <input id="password" name="password" type="password" minlength="8" required placeholder="At least 8 characters" />
          </div>
          <div class="col">
            <label for="confirmPassword">Confirm Password<span class="req">*</span></label>
            <input id="confirmPassword" name="confirmPassword" type="password" minlength="8" required placeholder="Repeat password" />
          </div>
        </div>

        <div class="form-footer">
          <label class="checkbox">
            <input type="checkbox" name="terms" required />
            I accept the <a href="terms_and_condition.html">terms & conditions</a>.
          </label>

          <div class="buttons">
            <button type="submit" class="btn primary">Register</button>
            <a class="btn ghost" href="farmer_login.jsp">Back to Login</a>
          </div>
        </div>
      </form>
    </main>

    <footer class="site-footer">
      <small>© Smart Animal Husbandry System</small>
    </footer>
  </div>

  <script>
    // Password match check
    const form = document.querySelector('.form');
    form.addEventListener('submit', function (e) {
      const pw = document.getElementById('password').value;
      const cpw = document.getElementById('confirmPassword').value;
      if (pw !== cpw) {
        e.preventDefault();
        alert('Passwords do not match. Please retype.');
      }
    });
  </script>
</body>
</html>
