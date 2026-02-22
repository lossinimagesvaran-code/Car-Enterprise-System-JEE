/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.carsalessystem.servlet;

import com.carsalessystem.entity.Car;
import com.carsalessystem.entity.Customer;
import com.carsalessystem.entity.Payment;
import com.carsalessystem.entity.Sale;
import com.carsalessystem.session.CarFacade;
import com.carsalessystem.session.CustomerFacade;
import com.carsalessystem.session.PaymentFacade;
import com.carsalessystem.session.SaleFacade;
import java.io.IOException;
import java.time.LocalDate;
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
@WebServlet(name = "CollectPayment", urlPatterns = {"/CollectPayment"})
public class CollectPayment extends HttpServlet {

    @EJB
    private CarFacade carFacade;

    @EJB
    private PaymentFacade paymentFacade;
    @EJB
    private SaleFacade saleFacade;
    @EJB
    private CustomerFacade customerFacade;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Long saleId = Long.parseLong(request.getParameter("saleId"));
        Sale sale = saleFacade.find(saleId);
        
        List<Customer> customers = customerFacade.findAll();
        
        request.setAttribute("sale", sale);
        request.setAttribute("customers", customers);
        request.getRequestDispatcher("collectPayment.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
    
    try {
        Long saleId = Long.parseLong(request.getParameter("saleId"));
        Double amount = Double.parseDouble(request.getParameter("amount"));
        
        Sale sale = saleFacade.find(saleId);
        
        // Record payment
        Payment payment = new Payment();
        payment.setAmount(amount);
        payment.setPaymentDate(LocalDate.now());
        payment.setSale(sale);
        paymentFacade.create(payment);
        
        // Update statuses
        sale.setStatus("paid");
        saleFacade.edit(sale);
        
        Car car = sale.getCar();
        car.setStatus("sold");
        carFacade.edit(car);
        
        // Set success message in session
        request.getSession().setAttribute("paymentMessage", 
            "Payment of $" + amount + " for " + car.getModel() + " recorded successfully!");
        
        // Redirect to dashboard with success message
        response.sendRedirect("dashboardSalesman.jsp");
        
    } catch (Exception e) {
        request.setAttribute("error", "Payment failed: " + e.getMessage());
        request.getRequestDispatcher("collectPayment.jsp").forward(request, response);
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
