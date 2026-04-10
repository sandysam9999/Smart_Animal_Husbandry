<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Farmer Medical Records - Smart Animal Husbandry</title>
  <link rel="stylesheet" href="CSS/farmer_medicalrecord.css">
</head>

<body>

<header class="header">
  <h1>🐄 Smart Animal Husbandry</h1>
  <p>Farmer Panel ➜ Animal Medical Records</p>
</header>

<main>

  <!-- Add New Medical Record Section -->
  <section class="add-section">
    <h2>➕ Add Medical Record</h2>

    <form action="FarmerMedicalRecordServlet" method="post">
      
      <div class="form-row">
        <div class="form-group">
          <label>Animal ID</label>
          <input type="number" name="animalId" placeholder="Enter animal ID" required>
        </div>

        <div class="form-group">
          <label>Disease / Issue</label>
          <input type="text" name="disease" placeholder="e.g. Fever, Infection" required>
        </div>
      </div>

      <div class="form-row">
        <div class="form-group">
          <label>Medication Given</label>
          <input type="text" name="medication" placeholder="e.g. Antibiotics" required>
        </div>

        <div class="form-group">
          <label>Treatment Date</label>
          <input type="date" name="treatmentDate" required>
        </div>
      </div>

      <div class="form-group">
        <label>Vet Notes</label>
        <textarea name="notes" placeholder="Enter vet notes…" required></textarea>
      </div>

      <button class="btn submit" type="submit">Save Record</button>
    </form>
  </section>

  <!-- Medical Records Table -->
  <section class="table-section">
    <h2>📋 Medical History</h2>

    <table class="medical-table">
      <thead>
      <tr>
        <th>ID</th>
        <th>Animal ID</th>
        <th>Disease</th>
        <th>Medication</th>
        <th>Treatment Date</th>
        <th>Notes</th>
        <th>Action</th>
      </tr>
      </thead>

      <tbody>
      <c:forEach var="mr" items="${medicalList}">
        <tr>
          <td>${mr.id}</td>
          <td>${mr.animalId}</td>
          <td>${mr.disease}</td>
          <td>${mr.medication}</td>
          <td>${mr.treatmentDate}</td>
          <td>${mr.notes}</td>

          <td>
            <form action="EditMedicalServlet" method="get" style="display:inline;">
              <input type="hidden" name="id" value="${mr.id}">
              <button class="btn edit">✏️</button>
            </form>

            <form action="DeleteMedicalServlet" method="post" style="display:inline;">
              <input type="hidden" name="id" value="${mr.id}">
              <button class="btn delete">🗑️</button>
            </form>
          </td>
        </tr>
      </c:forEach>
      </tbody>
    </table>

  </section>

</main>

<footer>
  <p>© 2025 Smart Animal Husbandry | Farmer Dashboard</p>
</footer>

</body>
</html>
