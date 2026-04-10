<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Farmer Inventory - Smart Animal Husbandry</title>
  <link rel="stylesheet" href="CSS/farmer_inventory.css">
</head>
<body>

<header>
  <h1>🐄 Smart Animal Husbandry</h1>
  <p>Farmer Panel ➜ Inventory Management</p>
</header>

<main>
  <!-- Inventory Overview Section -->
  <section class="inventory-section">
    <h2>📦 My Farm Inventory</h2>

    <table class="inventory-table">
      <thead>
        <tr>
          <th>ID</th>
          <th>Item Name</th>
          <th>Category</th>
          <th>Quantity</th>
          <th>Status</th>
          <th>Last Updated</th>
          <th>Action</th>
        </tr>
      </thead>
      <tbody>
        <!-- Loop over inventory items -->
        <c:forEach var="item" items="${inventoryList}">
          <tr>
            <td>${item.id}</td>
            <td>${item.name}</td>
            <td>${item.category}</td>
            <td>${item.quantity}</td>
            <td>
              <span class="status 
                <c:choose>
                  <c:when test="${item.status eq 'Available'}">available</c:when>
                  <c:when test="${item.status eq 'Low Stock'}">low</c:when>
                  <c:otherwise>out</c:otherwise>
                </c:choose>">
                ${item.status}
              </span>
            </td>
            <td>${item.lastUpdated}</td>
            <td>
              <form action="EditInventoryServlet" method="get" style="display:inline;">
                <input type="hidden" name="id" value="${item.id}" />
                <button class="btn edit">Edit</button>
              </form>
              <form action="DeleteInventoryServlet" method="post" style="display:inline;">
                <input type="hidden" name="id" value="${item.id}" />
                <button class="btn delete">Delete</button>
              </form>
            </td>
          </tr>
        </c:forEach>
      </tbody>
    </table>
  </section>

  <!-- Add New Inventory Item -->
  <section class="add-item">
    <h2>➕ Add New Inventory Item</h2>
    <form action="FarmerInventoryServlet" method="post">
      <div class="form-row">
        <div class="form-group">
          <label>Item Name</label>
          <input type="text" name="itemName" placeholder="Enter item name" required>
        </div>
        <div class="form-group">
          <label>Category</label>
          <select name="category" required>
            <option value="">Select Category</option>
            <option value="Fodder">Fodder</option>
            <option value="Medical">Medical</option>
            <option value="Equipment">Equipment</option>
            <option value="Other">Other</option>
          </select>
        </div>
      </div>

      <div class="form-row">
        <div class="form-group">
          <label>Quantity</label>
          <input type="text" name="quantity" placeholder="Enter quantity (e.g. 50 kg)" required>
        </div>
        <div class="form-group">
          <label>Status</label>
          <select name="status" required>
            <option value="Available">Available</option>
            <option value="Low Stock">Low Stock</option>
            <option value="Out of Stock">Out of Stock</option>
          </select>
        </div>
      </div>

      <button type="submit" class="btn submit">Add Item</button>
    </form>
  </section>
</main>

<footer>
  <p>© 2025 Smart Animal Husbandry | Farmer Dashboard</p>
</footer>

</body>
</html>
