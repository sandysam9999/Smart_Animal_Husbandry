package controller;

import DTO.FarmerInventoryDTO;
import Model.FarmerInventoryModel;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class FarmerInventoryServlet extends HttpServlet
{
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        response.sendRedirect("login.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        String itemName = request.getParameter("itemName");
        String category = request.getParameter("category");
        String quantity = request.getParameter("quantity");
        String status = request.getParameter("status");

        FarmerInventoryDTO inv = new FarmerInventoryDTO();
        inv.setItemName(itemName);
        inv.setCategory(category);
        inv.setQuantity(quantity);
        inv.setStatus(status);

        FarmerInventoryModel mod = new FarmerInventoryModel();
        boolean result = mod.IsInserted(inv);

        if(result)
        {
            response.sendRedirect("farmer_inventory.jsp");
        }
        else
        {
            System.out.println("Error inserting inventory data");
        }
    }
}
