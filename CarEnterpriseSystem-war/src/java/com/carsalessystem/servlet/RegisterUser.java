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

/**
 *
 * @author Lossini
 */
@WebServlet(name = "RegisterUser", urlPatterns = {"/RegisterUser"})
public class RegisterUser extends HttpServlet {

    @EJB
    private StaffFacade staffFacade;

    @EJB
    private SalesmanFacade salesmanFacade;

    @EJB
    private CustomerFacade customerFacade;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        String name = request.getParameter("name");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        if (password == null || password.length() < 6) {
            response.sendRedirect("register.jsp?error=Password+too+short");
            return;
        }

        switch (role) {
            case "customer":
                Customer customer = new Customer();
                customer.setName(name);
                customer.setUsername(username);
                customer.setPassword(password);
                customerFacade.create(customer);
                break;
            case "salesman":
                Salesman salesman = new Salesman();
                salesman.setName(name);
                salesman.setUsername(username);
                salesman.setPassword(password);
                salesman.setStatus("Pending"); // Default status
                salesmanFacade.create(salesman);
                break;
            case "staff":
                Staff staff = new Staff();
                staff.setName(name);
                staff.setUsername(username);
                staff.setPassword(password);
                staffFacade.create(staff);
                break;
            default:
                response.sendRedirect("register.jsp?error=Invalid+role+selected");
                return;
        }

        response.sendRedirect("login.jsp");
    }

    @Override
    public String getServletInfo() {
        return "Handles unified user registration.";
    }
}
