/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.carsalessystem.servlet;

import com.carsalessystem.entity.Car;
import com.carsalessystem.entity.Customer;
import com.carsalessystem.entity.Sale;
import com.carsalessystem.entity.Salesman;
import com.carsalessystem.session.CarFacade;
import com.carsalessystem.session.SaleFacade;
import com.carsalessystem.session.SalesmanFacade;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import java.util.Random;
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
@WebServlet(name = "BookCar", urlPatterns = {"/BookCar"})
public class BookCar extends HttpServlet {

    @EJB
    private CarFacade carFacade;

    @EJB
    private SaleFacade saleFacade;

    @EJB
    private SalesmanFacade salesmanFacade;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
    throws ServletException, IOException {
    
    HttpSession session = request.getSession();
    Customer customer = (Customer) session.getAttribute("loggedInCustomer");
    
    if (customer == null) {
        session.setAttribute("error", "You must be logged in to book a car");
        response.sendRedirect("login.jsp");
        return;
    }
    
    try {
        Long carId = Long.parseLong(request.getParameter("carId"));
        Car car = carFacade.find(carId);
        
        if (car == null) {
            session.setAttribute("error", "The selected car does not exist");
            response.sendRedirect("ViewAvailableCars");
            return;
        }
        
        if (!"available".equals(car.getStatus())) {
            session.setAttribute("error", "The selected car is no longer available");
            response.sendRedirect("ViewAvailableCars");
            return;
        }
        
        // Assign random salesman
        List<Salesman> salesmen = salesmanFacade.findAll();
        if (salesmen.isEmpty()) {
            session.setAttribute("error", "No salesmen available to process your booking");
            response.sendRedirect("ViewAvailableCars");
            return;
        }
        
        Salesman salesman = salesmen.get(new Random().nextInt(salesmen.size()));
        
        // Create sale record
        Sale sale = new Sale();
        sale.setCar(car);
        sale.setCustomer(customer);
        sale.setSalesman(salesman);
        sale.setStatus("booked");
        sale.setDate(LocalDate.now());
        saleFacade.create(sale);
        
        // Update car status
        car.setStatus("booked");
        carFacade.edit(car);
        
        session.setAttribute("message", "Successfully booked " + car.getModel());
        response.sendRedirect("dashboardCustomer.jsp");
        
    } catch (NumberFormatException e) {
        session.setAttribute("error", "Invalid car ID format");
        response.sendRedirect("ViewAvailableCars");
    } catch (Exception e) {
        e.printStackTrace(); // Log the error to server logs
        session.setAttribute("error", "Booking failed: " + e.getMessage());
        response.sendRedirect("ViewAvailableCars");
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
