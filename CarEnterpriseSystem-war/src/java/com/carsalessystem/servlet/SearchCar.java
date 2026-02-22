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
@WebServlet(name = "SearchCar", urlPatterns = {"/SearchCar"})
public class SearchCar extends HttpServlet {

    @EJB
    private CarFacade carFacade;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Show all cars by default
        request.setAttribute("carList", carFacade.findAll());
        request.getRequestDispatcher("viewCar.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String keyword = request.getParameter("keyword").toLowerCase();
        List<Car> list = carFacade.findAll().stream()
            .filter(c -> c.getModel().toLowerCase().contains(keyword) ||
                        c.getVin().toLowerCase().contains(keyword))
            .collect(Collectors.toList());
        request.setAttribute("carList", list);
        request.getRequestDispatcher("viewCar.jsp").forward(request, response);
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
