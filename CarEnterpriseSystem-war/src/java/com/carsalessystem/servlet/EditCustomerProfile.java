/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.carsalessystem.servlet;

import com.carsalessystem.entity.Customer;
import com.carsalessystem.session.CustomerFacade;
import java.io.IOException;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Lossini
 */
@WebServlet(name = "EditCustomerProfile", urlPatterns = {"/EditCustomerProfile"})
public class EditCustomerProfile extends HttpServlet {

    @EJB
    private CustomerFacade customerFacade;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    HttpSession session = request.getSession();
    Customer customer = (Customer) session.getAttribute("loggedInCustomer");
    
    if (customer == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // Forward to the edit profile JSP
    RequestDispatcher rd = request.getRequestDispatcher("editCustomerProfile.jsp");
    rd.forward(request, response);
}

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Your existing doPost implementation
        HttpSession session = request.getSession();
        Customer customer = (Customer) session.getAttribute("loggedInCustomer");

        if (customer == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String name = request.getParameter("name");
        String password = request.getParameter("password");

        try {
            customer.setName(name);
            customer.setPassword(password);
            customerFacade.edit(customer);
            session.setAttribute("loggedInCustomer", customer);
            request.setAttribute("message", "Profile updated successfully.");
        } catch (Exception e) {
            request.setAttribute("error", "Error updating profile: " + e.getMessage());
        }

        RequestDispatcher rd = request.getRequestDispatcher("dashboardCustomer.jsp");
        rd.forward(request, response);
    }


    @Override
    public String getServletInfo() {
        return "EditCustomerProfile servlet";
    }

}
