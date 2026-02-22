/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.carsalessystem.servlet;

import com.carsalessystem.entity.Sale;
import com.carsalessystem.session.SaleFacade;
import java.io.IOException;
import java.io.PrintWriter;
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
@WebServlet(name = "GetSalesByCustomer", urlPatterns = {"/GetSalesByCustomer"})
public class GetSalesByCustomer extends HttpServlet {

    @EJB
    private SaleFacade saleFacade;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        Long customerId = Long.parseLong(request.getParameter("customerId"));
        List<Sale> sales = saleFacade.findByCustomerId(customerId);

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        for (Sale s : sales) {
            out.println("<option value='" + s.getId() + "'>Sale #" + s.getId() + " - " + s.getCar().getModel() + "</option>");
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
