package controller;

import DTO.NgoDTO;
import Model.NgoRegisterAuthenticator;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import utils.PasswordHasher;

public class NgoRegisterChecker extends HttpServlet {
    
    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect("home.html");
    }

    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // Collect form data
        String orgName = request.getParameter("orgName");
        String regNo = request.getParameter("regNo");
        String contactName = request.getParameter("contactName");
        String designation = request.getParameter("designation");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String website = request.getParameter("website");
        String region = request.getParameter("region");
        String address = request.getParameter("address");
        String description = request.getParameter("description");
        String regDoc = request.getParameter("regDoc");
        String logo = request.getParameter("logo");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        // Debugging logs
        System.out.println("name : " + orgName);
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
        NgoDTO user = new NgoDTO();
        user.setOrgName(orgName);
        user.setRegNo(regNo);
        user.setContactName(contactName);
        user.setDesignation(designation);
        user.setEmail(email);
        user.setPhone(phone);
        user.setWebsite(website);
        user.setRegion(region);
        user.setAddress(address);
        user.setDescription(description);
        user.setRegDoc(regDoc);
        user.setLogo(logo);
        user.setPassword(hashedPassword);
        user.setConfirmPassword(hashedPassword);

        // Call authenticator
        NgoRegisterAuthenticator auth = new NgoRegisterAuthenticator();
        boolean reg = auth.isRegister(user);

        if (reg) {
            response.sendRedirect("ngo_login.jsp");
        } else {
            System.out.println("Registration failed!");
            response.sendRedirect("home.html");
        }
    }
}