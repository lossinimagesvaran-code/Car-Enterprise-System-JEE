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
import com.carsalessystem.session.CustomerFacade;
import com.carsalessystem.session.SaleFacade;
import com.carsalessystem.session.SalesmanFacade;
import java.io.IOException;
import java.time.LocalDate;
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
@WebServlet(name = "AddSale", urlPatterns = {"/AddSale"})
public class AddSale extends HttpServlet {

    @EJB
    private SaleFacade saleFacade;

    @EJB
    private CarFacade carFacade;

    @EJB
    private SalesmanFacade salesmanFacade;

    @EJB
    private CustomerFacade customerFacade;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Long carId = Long.parseLong(request.getParameter("carId"));
        Long customerId = Long.parseLong(request.getParameter("customerId"));
        String salesmanUsername = (String) request.getSession().getAttribute("username");

        Car car = carFacade.find(carId);
        Customer customer = customerFacade.find(customerId);
        Salesman salesman = salesmanFacade.findAll().stream()
            .filter(s -> s.getUsername().equals(salesmanUsername)).findFirst().orElse(null);

        Sale sale = new Sale();
        sale.setCar(car);
        sale.setCustomer(customer);
        sale.setSalesman(salesman);
        sale.setDate(LocalDate.now());
        sale.setStatus("booked");

        saleFacade.create(sale);

        response.sendRedirect("dashboardSalesman.jsp");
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
