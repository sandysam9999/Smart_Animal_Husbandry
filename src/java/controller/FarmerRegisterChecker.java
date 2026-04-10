package controller;

import DTO.FarmerDTO;
import Model.FarmerRegisterAuthenticator;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import utils.PasswordHasher;

public class FarmerRegisterChecker extends HttpServlet {
    
    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect("home.html");
    }

    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // Collect form data
        String name = request.getParameter("fullname");
        String gender = request.getParameter("gender");
        String email = request.getParameter("email");
        String mobile = request.getParameter("mobile");
        String village = request.getParameter("village");
        String district = request.getParameter("district");
        String fulladdress = request.getParameter("fulladdress");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        // Debugging logs
        System.out.println("name : " + name);
        System.out.println("email : " + email);
        System.out.println("district : " + district);
        System.out.println("gender : " + gender);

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
        FarmerDTO user = new FarmerDTO();
        user.setFullname(name);
        user.setGender(gender);
        user.setEmail(email);
        user.setMobile(mobile);
        user.setVillage(village);
        user.setDistrict(district);
        user.setFulladdress(fulladdress);
        user.setPassword(hashedPassword);
        user.setConfirm_password(hashedPassword);

        // Call authenticator
        FarmerRegisterAuthenticator auth = new FarmerRegisterAuthenticator();
        boolean reg = auth.isRegister(user);

        if (reg) {
            response.sendRedirect("farmer_login.jsp");
        } else {
            System.out.println("Registration failed!");
            response.sendRedirect("home.html");
        }
    }
}