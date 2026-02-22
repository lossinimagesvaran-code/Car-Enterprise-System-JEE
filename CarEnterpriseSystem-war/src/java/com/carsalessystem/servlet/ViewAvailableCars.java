/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.carsalessystem.servlet;

import com.carsalessystem.entity.Car;
import com.carsalessystem.session.CarFacade;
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
@WebServlet(name = "ViewAvailableCars", urlPatterns = {"/ViewAvailableCars"})
public class ViewAvailableCars extends HttpServlet {

    @EJB
    private CarFacade carFacade;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Check role and redirect to appropriate view
        String role = (String) request.getSession().getAttribute("role");
        List<Car> availableCars = carFacade.findAll().stream()
                .filter(c -> "available".equals(c.getStatus()))
                .collect(Collectors.toList());
        
        request.setAttribute("carList", availableCars);
        
        if ("salesman".equals(role)) {
            request.getRequestDispatcher("viewAvailableCars.jsp").forward(request, response);
        } else if ("customer".equals(role)) {
            request.getRequestDispatcher("viewAvailableCarsCustomer.jsp").forward(request, response);
        } else {
            response.sendRedirect("login.jsp");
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
