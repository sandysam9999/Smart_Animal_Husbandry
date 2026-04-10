package controller;

import DTO.FarmerMedicalRecordDTO;
import Model.FarmerMedicalRecordModel;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class FarmerMedicalRecordServlet extends HttpServlet
{
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        response.sendRedirect("farmer_medicalrecord.jsp");
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        String animalId = request.getParameter("animalId");
        String disease = request.getParameter("disease");
        String medication = request.getParameter("medication");
        String treatmentDate = request.getParameter("treatmentDate");
        String notes = request.getParameter("notes");

        FarmerMedicalRecordDTO dto = new FarmerMedicalRecordDTO();
        dto.setAnimalId(animalId);
        dto.setDisease(disease);
        dto.setMedication(medication);
        dto.setTreatmentDate(treatmentDate);
        dto.setNotes(notes);

        FarmerMedicalRecordModel model = new FarmerMedicalRecordModel();
        boolean inserted = model.IsInserted(dto);

        if(inserted)
        {
            response.sendRedirect("farmer_medicalrecord.jsp");
        }
        else
        {
            System.out.println("Error inserting medical record.");
        }
    }
}
