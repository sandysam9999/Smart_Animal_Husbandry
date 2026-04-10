package controller;

import DTO.FarmerVetBookingDTO;
import DTO.VetAppointmentDTO;
import Model.FarmerVetBookingModel;
import Model.FarmerAppointmentModel;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class FarmerVetBookingServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String farmerName = request.getParameter("farmerName");

        FarmerAppointmentModel model = new FarmerAppointmentModel();
        List<VetAppointmentDTO> list =
                model.getAppointmentsByFarmer(farmerName);

        request.setAttribute("appointmentList", list);

        request.getRequestDispatcher("farmer_vetservices.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        FarmerVetBookingDTO booking = new FarmerVetBookingDTO();

        booking.setFarmerName(request.getParameter("farmerName"));
        booking.setContact(request.getParameter("contact"));
        booking.setAnimalType(request.getParameter("animalType"));
        booking.setSymptoms(request.getParameter("symptoms"));
        booking.setDate(request.getParameter("date"));
        booking.setTime(request.getParameter("time"));
        booking.setVet(request.getParameter("vet"));

        FarmerVetBookingModel model = new FarmerVetBookingModel();
        model.IsInserted(booking);

        response.sendRedirect(
            "FarmerVetBookingServlet?farmerName=" + booking.getFarmerName()
        );
    }
}
