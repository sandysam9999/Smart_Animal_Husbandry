package controller;

import DTO.VetDTO;
import Model.VetRegisterAuthenticator;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import utils.PasswordHasher;

public class VetRegisterChecker extends HttpServlet {
    
    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect("home.html");
    }

    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // Collect form data
        String fullname = request.getParameter("fullname");
        String license = request.getParameter("license");
        String specialization = request.getParameter("specialization");
        String experience = request.getParameter("experience");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String clinic = request.getParameter("clinic");
        String location = request.getParameter("location");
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
        VetDTO user = new VetDTO();
        user.setFullname(fullname);
        user.setLicense(license);
        user.setSpecialization(specialization);
        user.setExperience(experience);
        user.setEmail(email);
        user.setPhone(phone);
        user.setClinic(clinic);
        user.setLocation(location);
        user.setPassword(hashedPassword);
        user.setConfirmPassword(hashedPassword);

        // Call authenticator
        VetRegisterAuthenticator auth = new VetRegisterAuthenticator();
        boolean reg = auth.isRegister(user);

        if (reg) {
            response.sendRedirect("veterinary_login.jsp");
        } else {
            System.out.println("Registration failed!");
            response.sendRedirect("home.html");
        }
    }
}