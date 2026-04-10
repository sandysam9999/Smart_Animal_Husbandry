<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Farmer Dashboard - Animal Section</title>
  <link rel="stylesheet" href="CSS/farmer_animal.css">
</head>
<body>
  <div class="dashboard-container">
    <header class="dashboard-header">
      <h1>🐄 Animal Management</h1>
      <p>Maintain detailed records of your animals with ease.</p>
    </header>

    <main class="dashboard-content">
      <section class="animal-form-section">
        <h2>Add / Update Animal</h2>

        <form action="FarmerAnimalServlet" method="post">
          <div class="form-row">
            <div class="form-group">
              <label>Animal Type</label>
              <input type="text" name="animalType" placeholder="e.g. Cow, Goat, Buffalo" required>
            </div>

            <div class="form-group">
              <label>Breed</label>
              <input type="text" name="breed" placeholder="e.g. Jersey, Sirohi" required>
            </div>

            <div class="form-group">
              <label>Age (Years)</label>
              <input type="number" name="age" min="0" required>
            </div>

            <div class="form-group">
              <label>Health Status</label>
              <select name="healthStatus" required>
                <option>Healthy</option>
                <option>Needs Checkup</option>
                <option>Under Treatment</option>
                <option>Recovered</option>
              </select>
            </div>

            <div class="form-group">
              <label>Last Vaccination Date</label>
              <input type="date" name="vaccinationDate" required>
            </div>
          </div>

          <div class="form-btn-container">
            <button type="submit" class="btn-add">➕ Add Animal</button>
            <button type="reset" class="btn-reset">🔄 Reset</button>
          </div>
        </form>
      </section>

      <section class="animal-table-section">
        <h2>Animal Records</h2>

        <table id="animalTable">
          <thead>
            <tr>
              <th>ID</th>
              <th>Type</th>
              <th>Breed</th>
              <th>Age</th>
              <th>Health</th>
              <th>Vaccination</th>
              <th>Status</th>
              <th>Action</th>
            </tr>
          </thead>

          <tbody id="animalTableBody">
            <!-- Dynamic Animal List -->
            <c:forEach var="ani" items="${animalList}">
              <tr>
                <td>${ani.id}</td>
                <td>${ani.animalType}</td>
                <td>${ani.breed}</td>
                <td>${ani.age}</td>
                <td>${ani.healthStatus}</td>
                <td>${ani.vaccinationDate}</td>
                <td><span class="status approved">Approved</span></td>

                <td>
                  <form action="EditAnimalServlet" method="get" style="display:inline;">
                    <input type="hidden" name="id" value="${ani.id}">
                    <button class="edit">✏️</button>
                  </form>

                  <form action="DeleteAnimalServlet" method="post" style="display:inline;">
                    <input type="hidden" name="id" value="${ani.id}">
                    <button class="delete">🗑️</button>
                  </form>
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </section>
    </main>
  </div>
</body>
</html>
