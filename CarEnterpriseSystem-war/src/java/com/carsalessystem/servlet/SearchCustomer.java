/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.carsalessystem.servlet;

import com.carsalessystem.entity.Customer;
import com.carsalessystem.session.CustomerFacade;
import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;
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
@WebServlet(name = "SearchCustomer", urlPatterns = {"/SearchCustomer"})
public class SearchCustomer extends HttpServlet {

    @EJB
    private CustomerFacade customerFacade;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Show all customers by default
        request.setAttribute("customerList", customerFacade.findAll());
        request.getRequestDispatcher("viewCustomer.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String keyword = request.getParameter("keyword").toLowerCase();
        List<Customer> list = customerFacade.findAll().stream()
            .filter(c -> c.getUsername().toLowerCase().contains(keyword) || 
                        c.getName().toLowerCase().contains(keyword))
            .collect(Collectors.toList());
        request.setAttribute("customerList", list);
        request.getRequestDispatcher("viewCustomer.jsp").forward(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Handles customer search functionality";
    }

}
