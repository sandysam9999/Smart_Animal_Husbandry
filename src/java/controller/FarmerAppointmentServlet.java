package controller;

import Model.FarmerAppointmentModel;
import DTO.VetAppointmentDTO;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.List;

public class FarmerAppointmentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // TEMP: static farmer name (later replace with session)
        String farmerName = request.getParameter("farmerName");

        FarmerAppointmentModel model = new FarmerAppointmentModel();
        List<VetAppointmentDTO> list =
                model.getAppointmentsByFarmer(farmerName);

        request.setAttribute("appointmentList", list);
        request.getRequestDispatcher("farmer_appointments.jsp")
               .forward(request, response);
    }
}
