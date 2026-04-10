package controller;

import Model.VetAppointmentModel;
import DTO.VetAppointmentDTO;
import DB.DBconnector;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/VetAppointmentServlet")   // 🔥 THIS WAS MISSING
public class VetAppointmentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        VetAppointmentModel dao =
                new VetAppointmentModel(DBconnector.getConnection());

        List<VetAppointmentDTO> list = dao.getAllAppointments();

        request.setAttribute("appointmentList", list);
        request.getRequestDispatcher("vet_appointment.jsp")
               .forward(request, response);
    }
}
