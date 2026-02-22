/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.carsalessystem.servlet;

import com.carsalessystem.entity.Customer;
import com.carsalessystem.entity.Salesman;
import com.carsalessystem.entity.Staff;
import com.carsalessystem.session.CustomerFacade;
import com.carsalessystem.session.SalesmanFacade;
import com.carsalessystem.session.StaffFacade;
import java.io.IOException;
import javax.ejb.EJB;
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
@WebServlet(name = "Login", urlPatterns = {"/Login"})
public class Login extends HttpServlet {

    @EJB
    private CustomerFacade customerFacade;

    @EJB
    private SalesmanFacade salesmanFacade;

    @EJB
    private StaffFacade staffFacade;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        HttpSession session = request.getSession();

        switch (role) {
            case "staff":
                Staff staff = staffFacade.findAll().stream()
                    .filter(s -> s.getUsername().equals(username) && s.getPassword().equals(password))
                    .findFirst().orElse(null);
                if (staff != null) {
                    session.setAttribute("user", staff);
                    session.setAttribute("role", "staff");
                    session.setAttribute("username", staff.getUsername());
                    response.sendRedirect("dashboardStaff.jsp");
                } else {
                    response.sendRedirect("login.jsp?error=1");
                }
                break;

            case "salesman":
                Salesman salesman = salesmanFacade.findAll().stream()
                    .filter(s -> s.getUsername().equals(username) && s.getPassword().equals(password))
                    .findFirst().orElse(null);
                if (salesman != null) {
                    session.setAttribute("user", salesman);
                    session.setAttribute("role", "salesman");
                    session.setAttribute("username", salesman.getUsername());
                    response.sendRedirect("dashboardSalesman.jsp");
                } else {
                    response.sendRedirect("login.jsp?error=1");
                }
                break;

            case "customer":
                Customer customer = customerFacade.findAll().stream()
                    .filter(c -> c.getUsername().equals(username) && c.getPassword().equals(password))
                    .findFirst().orElse(null);
                if (customer != null) {
                    session.setAttribute("user", customer);
                    session.setAttribute("role", "customer");
                    session.setAttribute("loggedInCustomer", customer);
                    response.sendRedirect("dashboardCustomer.jsp");
                } else {
                    response.sendRedirect("login.jsp?error=1");
                }
                break;
        }
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
