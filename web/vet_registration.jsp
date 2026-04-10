<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Veterinarian Registration | Smart Animal Husbandry System</title>
  <link rel="stylesheet" href="CSS/registration.css" />
</head>
<body>
  <div class="page-wrap">
    <header class="site-header">
      <div class="logo">? SAHS ? Veterinarian Registration</div>
      <nav class="top-nav">
        <a href="index.html">Home</a>
        <a href="login.html">Login</a>
      </nav>
    </header>

    <main class="card">
      <h1>Register as Veterinarian</h1>
      <p class="subtitle">Join the platform to provide expert care, manage cases and connect with farmers.</p>

      <form class="form" action="VetRegisterChecker" method="POST">
        <div class="row">
          <div class="col">
            <label for="fullname">Full Name<span class="req">*</span></label>
            <input id="fullname" name="fullname" type="text" required placeholder="e.g. Dr. Aditi Sharma" />
          </div>
          <div class="col">
            <label for="license">License Number<span class="req">*</span></label>
            <input id="license" name="license" type="text" required placeholder="e.g. VET123456" />
          </div>
        </div>

        <div class="row">
          <div class="col">
            <label for="specialization">Specialization</label>
            <input id="specialization" name="specialization" type="text" placeholder="e.g. Dairy Cattle, Poultry" />
          </div>
          <div class="col">
            <label for="experience">Years of Experience</label>
            <input id="experience" name="experience" type="number" min="0" placeholder="e.g. 5" />
          </div>
        </div>

        <div class="row">
          <div class="col">
            <label for="email">Email<span class="req">*</span></label>
            <input id="email" name="email" type="email" required placeholder="vet@example.com" />
          </div>
          <div class="col">
            <label for="phone">Mobile<span class="req">*</span></label>
            <input id="phone" name="phone" type="tel" pattern="[0-9]{10,15}" required placeholder="+91xxxxxxxxxx" />
          </div>
        </div>

        <div class="row">
          <div class="col">
            <label for="clinic">Clinic/Hospital Name</label>
            <input id="clinic" name="clinic" type="text" placeholder="e.g. Animal Care Clinic" />
          </div>
          <div class="col">
            <label for="location">Clinic Address<span class="req">*</span></label>
            <input id="location" name="location" type="text" required placeholder="Street, City, State, PIN" />
          </div>
        </div>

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
            I confirm that the above information is valid and I accept the <a href="terms_and_condition.html">terms & conditions</a>.
          </label>

          <div class="buttons">
            <button type="submit" class="btn primary">Register</button>
            <a class="btn ghost" href="veterinary_login.jsp">Back to Login</a>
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
