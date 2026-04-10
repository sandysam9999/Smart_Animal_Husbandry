package Model;

import DB.DBconnector;
import DTO.FarmerInventoryDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class FarmerInventoryModel {

    public boolean IsInserted(FarmerInventoryDTO inv)
    {
        String itemName = inv.getItemName();
        String category = inv.getCategory();
        String quantity = inv.getQuantity();
        String status = inv.getStatus();

        try
        {
            Connection con = DBconnector.getConnection();
            String query = "INSERT INTO inventory (itemName, category, quantity, status) VALUES (?,?,?,?)";
            PreparedStatement pst = con.prepareStatement(query);

            pst.setString(1, itemName);
            pst.setString(2, category);
            pst.setString(3, quantity);
            pst.setString(4, status);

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
