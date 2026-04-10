package Model;

import DB.DBconnector;
import DTO.FarmerAnimalDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class FarmerAnimalModel 
{
    public boolean IsInserted(FarmerAnimalDTO animal) 
    {
        String animalType = animal.getAnimalType();
        String breed = animal.getBreed();
        String age = animal.getAge();
        String healthStatus = animal.getHealthStatus();
        String vaccinationDate = animal.getVaccinationDate();

        try
        {
            Connection con = DBconnector.getConnection();
            String query = "INSERT INTO animals (animalType, breed, age, healthStatus, vaccinationDate) VALUES (?,?,?,?,?)";
            PreparedStatement pst = con.prepareStatement(query);
            pst.setString(1, animalType);
            pst.setString(2, breed);
            pst.setString(3, age);
            pst.setString(4, healthStatus);
            pst.setString(5, vaccinationDate);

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
