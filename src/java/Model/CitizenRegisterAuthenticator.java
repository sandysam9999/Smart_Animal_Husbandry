package Model;

import DTO.CitizenDTO;
import DB.DBconnector;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class CitizenRegisterAuthenticator
{
    public boolean isRegister(CitizenDTO user)
    {
       String fullname = user.getFullname();
       String gender = user.getGender();
       String email = user.getEmail();
       String phone = user.getPhone();
       String address = user.getAddress();
       String password = user.getPassword();
       String cpassword = user.getConfirmPassword();
       
       if (!password.equals(cpassword)) {
    System.out.println("Passwords do not match.");
    return false;
}

       String query = "INSERT INTO people_users (fullname , gender , email , phone , address , password) VALUES(?,?,?,?,?,?)";
       
       try
       {
        Connection con = DBconnector.getConnection();
        System.out.println("Connected");
        PreparedStatement pst = con.prepareStatement(query);
        pst.setString(1,fullname);
        pst.setString(2,gender);
        pst.setString(3,email);
        pst.setString(4,phone);
        pst.setString(5,address);
        pst.setString(6,password);
        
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