/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.carsalessystem.servlet;

import com.carsalessystem.entity.Sale;
import com.carsalessystem.entity.Salesman;
import com.carsalessystem.session.SaleFacade;
import com.carsalessystem.session.SalesmanFacade;
import java.io.IOException;
import java.util.List;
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
@WebServlet(name = "ViewSalesRecords", urlPatterns = {"/ViewSalesRecords"})
public class ViewSalesRecords extends HttpServlet {

     @EJB
    private SaleFacade saleFacade;

    @EJB
    private SalesmanFacade salesmanFacade;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");
        String role = (String) session.getAttribute("role");

        if (!"salesman".equals(role)) {
            response.sendRedirect("login.jsp");
            return;
        }

        Salesman salesman = salesmanFacade.findByUsername(username);
        if (salesman == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Sale> salesRecords = saleFacade.findBySalesman(salesman);
        List<Sale> assignedSales = saleFacade.findBySalesmanAndStatus(salesman, "booked");

        request.setAttribute("salesList", salesRecords);
        request.setAttribute("assignedSales", assignedSales);
        request.getRequestDispatcher("dashboardSalesman.jsp").forward(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Displays sales records for logged-in salesman";
    }

}
