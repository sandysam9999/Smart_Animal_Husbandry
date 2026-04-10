package Model;

import DB.DBconnector;
import DTO.FarmerMedicalRecordDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class FarmerMedicalRecordModel 
{
    public boolean IsInserted(FarmerMedicalRecordDTO record)
    {
        String animalId = record.getAnimalId();
        String disease = record.getDisease();
        String medication = record.getMedication();
        String treatmentDate = record.getTreatmentDate();
        String notes = record.getNotes();

        try
        {
            Connection con = DBconnector.getConnection();
            String query = "INSERT INTO medical_records (animalId, disease, medication, treatmentDate, notes) VALUES (?,?,?,?,?)";
            PreparedStatement pst = con.prepareStatement(query);

            pst.setString(1, animalId);
            pst.setString(2, disease);
            pst.setString(3, medication);
            pst.setString(4, treatmentDate);
            pst.setString(5, notes);

            int row = pst.executeUpdate();

            if(row > 0)
            {
                return true;
            }
        }
        catch(SQLException e)
        {
            System.out.println(e);
        }

        return false;
    }
}
