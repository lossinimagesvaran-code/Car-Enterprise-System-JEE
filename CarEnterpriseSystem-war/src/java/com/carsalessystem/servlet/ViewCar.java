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
@WebServlet(name = "ViewCar", urlPatterns = {"/ViewCar"})
public class ViewCar extends HttpServlet {

    @EJB
    private CarFacade carFacade;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Debugging output
            System.out.println("[DEBUG] CarFacade instance: " + carFacade);
            
            if (carFacade == null) {
                throw new ServletException("CarFacade is null - EJB not injected");
            }

            List<Car> carList = carFacade.findAll();
            System.out.println("[DEBUG] Retrieved car list size: " + (carList != null ? carList.size() : "null"));
            
            request.setAttribute("carList", carList);
            request.getRequestDispatcher("viewCar.jsp").forward(request, response);
            
        } catch (Exception e) {
            System.err.println("[ERROR] Exception in ViewCar servlet:");
            e.printStackTrace();
            
            // More detailed error message
            String errorMsg = "Error loading cars: " + e.getMessage();
            if (e.getCause() != null) {
                errorMsg += " (Caused by: " + e.getCause().getMessage() + ")";
            }
            request.setAttribute("errorMessage", errorMsg);
            request.getRequestDispatcher("error.jsp").forward(request, response);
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
