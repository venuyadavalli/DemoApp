package com.demo;

import java.io.IOException;

import com.demo.dao.OwnerDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

//public @interface OwnerServlet {
//
//}

@WebServlet("/OwnerServlet")
public class OwnerServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String action = request.getParameter("action");
        OwnerDAO dao = new OwnerDAO();

        if ("register".equals(action)) {
            String name = request.getParameter("name");
            String mobile = request.getParameter("mobile");
            String vehicleNo = request.getParameter("vehicle_no");
            String password = request.getParameter("password");
            dao.registerOwner(name, mobile, vehicleNo, password);
            response.sendRedirect("owner/ownerLogin.jsp");
        } 
        else if ("login".equals(action)) {
            String mobile = request.getParameter("mobile");
            String vehicleNo = request.getParameter("vehicle_no");
            String password = request.getParameter("password");
            Owner owner = dao.validateOwner(mobile, vehicleNo, password);
            if (owner != null) {
                request.getSession().setAttribute("owner", owner);
                response.sendRedirect("owner/ownerDashboard.jsp");
            } else {
                response.sendRedirect("owner/ownerLogin.jsp?error=1");
            }
        }
    }
}

