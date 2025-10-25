package com.giet;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.*;

@WebServlet("/RegisterServlet")  
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String DB_URL  = "jdbc:mysql://localhost:3306/test?useSSL=false&serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "2804";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        response.setContentType("text/html;charset=UTF-8");

        String name  = request.getParameter("name");
        String email = request.getParameter("email");
        String age   = request.getParameter("age");
        String pass  = request.getParameter("password");
        String dob   = request.getParameter("dob");

        try {
            int ageInt = Integer.parseInt(age);
            Date dobSql = Date.valueOf(dob);

            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
                String sql = "INSERT INTO users (Name, Email, Age, Password, DOB) VALUES (?, ?, ?, ?, ?)";
                try (PreparedStatement ps = con.prepareStatement(sql)) {
                    ps.setString(1, name);
                    ps.setString(2, email);
                    ps.setInt(3, ageInt);
                    ps.setString(4, pass);
                    ps.setDate(5, dobSql);

                    int rows = ps.executeUpdate();
                    if (rows > 0) {
         
                        HttpSession session = request.getSession();
                        session.setAttribute("user", name);

                        response.sendRedirect("index.jsp");
                    } else {
                        response.getWriter().println("<h3>Registration failed.</h3>");
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
