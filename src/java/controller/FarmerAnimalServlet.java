package controller;

import DTO.FarmerAnimalDTO;
import Model.FarmerAnimalModel;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class FarmerAnimalServlet extends HttpServlet
{

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        response.sendRedirect("farmer_animal.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        String animalType = request.getParameter("animalType");
        String breed = request.getParameter("breed");
        String age = request.getParameter("age");
        String healthStatus = request.getParameter("healthStatus");
        String vaccinationDate = request.getParameter("vaccinationDate");

        FarmerAnimalDTO ani = new FarmerAnimalDTO();
        ani.setAnimalType(animalType);
        ani.setBreed(breed);
        ani.setAge(age);
        ani.setHealthStatus(healthStatus);
        ani.setVaccinationDate(vaccinationDate);

        FarmerAnimalModel model = new FarmerAnimalModel();
        boolean check = model.IsInserted(ani);

        if(check)
        {
            response.sendRedirect("farmer_animal.jsp");
        }
        else
        {
            System.out.println("Error in inserting animal");
        }
    }
}
