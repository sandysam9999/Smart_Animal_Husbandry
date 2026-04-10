package Model;

import DTO.VetAppointmentDTO;
import DB.DBconnector;
import java.sql.*;
import java.util.*;

public class FarmerAppointmentModel {

    public List<VetAppointmentDTO> getAppointmentsByFarmer(String farmerName) {

        List<VetAppointmentDTO> list = new ArrayList<>();

        try {
            Connection con = DBconnector.getConnection();

            String sql = "SELECT * FROM vet_booking WHERE farmerName=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, farmerName);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                list.add(new VetAppointmentDTO(
                    rs.getInt("id"),
                    rs.getString("animalType"),
                    rs.getString("farmerName"),
                    rs.getString("date"),
                    rs.getString("status")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}
