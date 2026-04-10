package Model;

import DB.DBconnector;
import DTO.FarmerVetBookingDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;

public class FarmerVetBookingModel {

    public boolean IsInserted(FarmerVetBookingDTO booking) {

        try {
            Connection con = DBconnector.getConnection();

            // ✅ INSERT INCLUDING STATUS
            String query = "INSERT INTO vet_booking " +
                    "(farmerName, contact, animalType, symptoms, date, time, vet, status) " +
                    "VALUES (?,?,?,?,?,?,?,?)";

            PreparedStatement pst = con.prepareStatement(query);

            pst.setString(1, booking.getFarmerName());
            pst.setString(2, booking.getContact());
            pst.setString(3, booking.getAnimalType());
            pst.setString(4, booking.getSymptoms());
            pst.setString(5, booking.getDate());
            pst.setString(6, booking.getTime());
            pst.setString(7, booking.getVet());

            // ⭐ VERY IMPORTANT
            pst.setString(8, "Pending");

            return pst.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
