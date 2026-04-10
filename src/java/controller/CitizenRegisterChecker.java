package controller;

import DTO.CitizenDTO;
import Model.CitizenRegisterAuthenticator;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import utils.PasswordHasher;

public class CitizenRegisterChecker extends HttpServlet {
    
    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect("home.html");
    }

    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // Collect form data
        String fullname = request.getParameter("fullname");
        String gender = request.getParameter("gender");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        // Debugging logs
        System.out.println("name : " + fullname);
        System.out.println("email : " + email);

        // Validate password fields
        if (password == null || confirmPassword == null || 
            password.isEmpty() || confirmPassword.isEmpty()) {
            System.out.println("Password fields cannot be null or empty!");
            response.sendRedirect("home.html");  // Or show error.jsp
            return;
        }

        // Ensure passwords match before hashing
        String hashedPassword = PasswordHasher.hashIfMatch(password, confirmPassword);
        if (hashedPassword == null) {
            System.out.println("Passwords do not match!");
            response.sendRedirect("home.html");  // Or show error.jsp
            return;
        }

        // Create FarmerDTO object and set values
        CitizenDTO user = new CitizenDTO();
        user.setFullname(fullname);
        user.setGender(gender);
        user.setEmail(email);
        user.setPhone(phone);
        user.setAddress(address);
        user.setPassword(hashedPassword);
        user.setConfirmPassword(hashedPassword);

        // Call authenticator
        CitizenRegisterAuthenticator auth = new CitizenRegisterAuthenticator();
        boolean reg = auth.isRegister(user);

        if (reg) {
            response.sendRedirect("people_login.jsp");
        } else {
            System.out.println("Registration failed!");
            response.sendRedirect("home.html");
        }
    }
}