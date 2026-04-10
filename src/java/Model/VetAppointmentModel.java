package Model;

import DTO.VetAppointmentDTO;
import java.sql.*;
import java.util.*;

public class VetAppointmentModel {

    private Connection con;

    public VetAppointmentModel(Connection con) {
        this.con = con;
    }

    public List<VetAppointmentDTO> getAllAppointments() {

        List<VetAppointmentDTO> list = new ArrayList<>();

        try {
            String sql = 
                "SELECT id, animalType, farmerName, date, status FROM vet_booking";

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                String appointmentDate =
                        rs.getDate("date") != null
                        ? rs.getDate("date").toString()
                        : "";

                VetAppointmentDTO dto = new VetAppointmentDTO(
                    rs.getInt("id"),
                    rs.getString("animalType"),
                    rs.getString("farmerName"),
                    appointmentDate,
                    rs.getString("status")
                );

                list.add(dto);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public boolean updateStatus(int id, String status) {

        try {
            String sql = "UPDATE vet_booking SET status=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, status);
            ps.setInt(2, id);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
