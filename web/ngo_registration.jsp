<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>NGO Registration | Smart Animal Husbandry System</title>
  <link rel="stylesheet" href="CSS/registration.css" />
</head>
<body>
  <div class="page-wrap">
    <header class="site-header">
      <div class="logo">🩺 SAHS | NGO Registration</div>
      <nav class="top-nav">
        <a href="index.jsp">Home</a>
        <a href="ngo_login.jsp">Login</a>
      </nav>
    </header>

    <main class="card">
      <h1>Register Your NGO</h1>
      <p class="subtitle">
        Join the network to run campaigns, support farmers and respond to emergencies.
      </p>

      <form class="form" action="NgoRegisterChecker" method="POST">
        <div class="row">
          <div class="col">
            <label for="orgName">Organization Name<span class="req">*</span></label>
            <input id="orgName" name="orgName" type="text" required placeholder="e.g. Helping Hooves Foundation" />
          </div>

          <div class="col">
            <label for="regNo">Registration Number / Govt ID<span class="req">*</span></label>
            <input id="regNo" name="regNo" type="text" required placeholder="e.g. 1234567890" />
          </div>
        </div>

        <div class="row">
          <div class="col">
            <label for="contactName">Contact Person<span class="req">*</span></label>
            <input id="contactName" name="contactName" type="text" required placeholder="Full name" />
          </div>

          <div class="col">
            <label for="designation">Designation</label>
            <input id="designation" name="designation" type="text" placeholder="e.g. Program Manager" />
          </div>
        </div>

        <div class="row">
          <div class="col">
            <label for="email">Official Email<span class="req">*</span></label>
            <input id="email" name="email" type="email" required placeholder="contact@ngo.org" />
          </div>

          <div class="col">
            <label for="phone">Mobile / Phone<span class="req">*</span></label>
            <input id="phone" name="phone" type="tel" required pattern="[0-9]{10,15}" placeholder="+91xxxxxxxxxx" />
          </div>
        </div>

        <div class="row">
          <div class="col">
            <label for="website">Website (optional)</label>
            <input id="website" name="website" type="url" placeholder="https://example.org" />
          </div>

          <div class="col">
            <label for="region">Operating Region<span class="req">*</span></label>
            <select id="region" name="region" required>
              <option value="">Select region</option>
              <option>Local (District)</option>
              <option>State-wide</option>
              <option>National</option>
            </select>
          </div>
        </div>

        <label for="address">Address<span class="req">*</span></label>
        <textarea id="address" name="address" rows="3" required placeholder="Street, City, State, PIN"></textarea>

        <label for="desc">Short Description / Mission</label>
        <textarea id="desc" name="description" rows="4" placeholder="Describe your NGO's focus and services"></textarea>

        <div class="row">
          <div class="col">
            <label for="regDoc">Upload Registration Document (PDF / Image) 
              <span class="muted">(max 5MB)</span>
            </label>
            <input id="regDoc" name="regDoc" type="file" accept=".pdf,image/*" />
          </div>

          <div class="col">
            <label for="logo">Upload Logo (optional)</label>
            <input id="logo" name="logo" type="file" accept="image/*" />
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
            I confirm that all information is correct and I accept the 
            <a href="terms_and_condition.jsp">terms & conditions</a>.
          </label>

          <div class="buttons">
            <button type="submit" class="btn primary">Register NGO</button>
            <a class="btn ghost" href="ngo_login.jsp">Back to Login</a>
          </div>
        </div>
      </form>
    </main>

    <footer class="site-footer">
      <small>© Smart Animal Husbandry System</small>
    </footer>
  </div>

  <script>
    // Client-side password match check
    const form = document.querySelector('.form');
    form.addEventListener('submit', function (e) {
      const pw = document.getElementById('password').value;
      const cpw = document.getElementById('confirmPassword').value;
      if (pw !== cpw) {
        e.preventDefault();
        alert('Passwords do not match. Please retype.');
        document.getElementById('password').focus();
      }
    });
  </script>
</body>
</html>
