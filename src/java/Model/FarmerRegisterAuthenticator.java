package Model;

import DTO.FarmerDTO;
import DB.DBconnector;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class FarmerRegisterAuthenticator
{
    public boolean isRegister(FarmerDTO user)
    {
       String name = user.getFullname();
       String gender = user.getGender();
       String email = user.getEmail();
       String mobile = user.getMobile();
       String village = user.getVillage();
       String district = user.getDistrict();
       String fulladdress = user.getFulladdress();
       String password = user.getPassword();
       String cpassword = user.getConfirm_password();
       
       if (!password.equals(cpassword)) {
    System.out.println("Passwords do not match.");
    return false;
}

       String query = "INSERT INTO farmer_user (name , gender , email , mobile , village , district, fulladdress , password) VALUES(?,?,?,?,?,?,?,?)";
       
       try
       {
        Connection con = DBconnector.getConnection();
        System.out.println("Connected");
        PreparedStatement pst = con.prepareStatement(query);
        pst.setString(1,name);
        pst.setString(2,gender);
        pst.setString(3,email);
        pst.setString(4,mobile);
        pst.setString(5,village);
        pst.setString(6,district);
        pst.setString(7,fulladdress);
        pst.setString(8,password);
        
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