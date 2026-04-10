package Model;

import DTO.NgoDTO;
import DB.DBconnector;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class NgoRegisterAuthenticator
{
    public boolean isRegister(NgoDTO user)
    {
       String orgName = user.getOrgName();
       String regNo = user.getRegNo();
       String contactName = user.getContactName();
       String designation = user.getDesignation();
       String email = user.getEmail();
       String phone = user.getPhone();
       String website = user.getWebsite();
       String region = user.getRegion();
       String address = user.getAddress();
       String description = user.getDescription();
       String regDoc = user.getRegDoc();
       String logo = user.getLogo();
       String password = user.getPassword();
       String cpassword = user.getConfirmPassword();
       
       if (!password.equals(cpassword)) {
    System.out.println("Passwords do not match.");
    return false;
}

       String query = "INSERT INTO ngo_users (orgName , regNo , contactName , designation , email , phone , website , region , address , description , regDoc , logo , password) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?)";
       
       try
       {
        Connection con = DBconnector.getConnection();
        System.out.println("Connected");
        PreparedStatement pst = con.prepareStatement(query);
        pst.setString(1,orgName);
        pst.setString(2,regNo);
        pst.setString(3,contactName);
        pst.setString(4,designation);
        pst.setString(5,email);
        pst.setString(6,phone);
        pst.setString(7,website);
        pst.setString(8,region);
        pst.setString(9,address);
        pst.setString(10,description);
        pst.setString(11,regDoc);
        pst.setString(12,logo);
        pst.setString(13,password);
        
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