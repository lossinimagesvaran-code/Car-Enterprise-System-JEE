/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.carsalessystem.servlet;

import com.carsalessystem.entity.Sale;
import com.carsalessystem.session.SaleFacade;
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
@WebServlet(name = "AddSalesmanComment", urlPatterns = {"/AddSalesmanComment"})
public class AddSalesmanComment extends HttpServlet {

    @EJB
    private SaleFacade saleFacade;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Long saleId = Long.parseLong(request.getParameter("saleId"));
        String comment = request.getParameter("comment");

        Sale sale = saleFacade.find(saleId);
        sale.setSalesmanComment(comment);

        saleFacade.edit(sale);
        response.sendRedirect("dashboardSalesman.jsp");
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("addSalesmanComment.jsp").forward(request, response);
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
