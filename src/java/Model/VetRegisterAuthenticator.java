package Model;

import DTO.VetDTO;
import DB.DBconnector;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class VetRegisterAuthenticator
{
    public boolean isRegister(VetDTO user)
    {
       String fullname = user.getFullname();
       String license = user.getLicense();
       String specialization = user.getSpecialization();
       String experience = user.getExperience();
       String email = user.getEmail();
       String phone = user.getPhone();
       String clinic = user.getClinic();
       String location = user.getLocation();
       String password = user.getPassword();
       String cpassword = user.getConfirmPassword();
       
       if (!password.equals(cpassword)) {
    System.out.println("Passwords do not match.");
    return false;
}

       String query = "INSERT INTO vet_users (fullname , license , specialization , experience , email , phone , clinic , location , password) VALUES(?,?,?,?,?,?,?,?,?)";
       
       try
       {
        Connection con = DBconnector.getConnection();
        System.out.println("Connected");
        PreparedStatement pst = con.prepareStatement(query);
        pst.setString(1,fullname);
        pst.setString(2,license);
        pst.setString(3,specialization);
        pst.setString(4,experience);
        pst.setString(5,email);
        pst.setString(6,phone);
        pst.setString(7,clinic);
        pst.setString(8,location);
        pst.setString(9,password);
        
        int row = pst.executeUpdate();
        return row > 0;
       }
       catch(SQLException e)
    {
        System.out.println(e);
    }
       return false;
    }
}