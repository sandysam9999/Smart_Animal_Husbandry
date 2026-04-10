package controller;

import DTO.CitizenDTO;
import Model.CitizenLoginAuthenticator;
import java.io.IOException;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class CitizenLoginChecker extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        CitizenDTO user = new CitizenDTO();
        user.setEmail(email);
        user.setPassword(password); // plain text, NOT hashed here

        CitizenLoginAuthenticator auth = new CitizenLoginAuthenticator();
        int id = 0;
        try {
            id = auth.isLogin(user);
        } catch (SQLException ex) {
            Logger.getLogger(CitizenLoginChecker.class.getName()).log(Level.SEVERE, null, ex);
        }

        if (id != 0) {
            System.out.println("✅ Login success for: " + email);
            HttpSession session = request.getSession();
            session.setAttribute("userId", id);
            session.setAttribute("userEmail", email);
            response.sendRedirect("people_dashboard.jsp");
        } else {
            System.out.println("❌ Login failed for: " + email);
            response.sendRedirect("people_login.jsp?error=1");
        }
    }
}
