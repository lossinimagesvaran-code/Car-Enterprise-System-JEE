/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.carsalessystem.servlet;

import com.carsalessystem.entity.Car;
import com.carsalessystem.session.CarFacade;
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
@WebServlet(name = "AddCar", urlPatterns = {"/AddCar"})
public class AddCar extends HttpServlet {

    @EJB
    private CarFacade carFacade;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String vin = request.getParameter("vin");
        String model = request.getParameter("model");
        String brand = request.getParameter("brand");
        String priceStr = request.getParameter("price");
        String status = request.getParameter("status");

        try {
            double price = Double.parseDouble(priceStr);

            Car car = new Car();
            car.setVin(vin);
            car.setModel(model);
            car.setBrand(brand);
            car.setPrice(price);
            car.setStatus(status);

            carFacade.create(car);
            response.sendRedirect("ViewCar");
        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error adding car: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    @Override
    public String getServletInfo() {
        return "AddCar servlet";
    }

}
