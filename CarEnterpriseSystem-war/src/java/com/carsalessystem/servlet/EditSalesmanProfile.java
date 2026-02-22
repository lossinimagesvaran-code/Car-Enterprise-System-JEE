/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.carsalessystem.servlet;

import com.carsalessystem.entity.Salesman;
import com.carsalessystem.session.SalesmanFacade;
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
@WebServlet(name = "EditSalesmanProfile", urlPatterns = {"/EditSalesmanProfile"})
public class EditSalesmanProfile extends HttpServlet {

    @EJB
    private SalesmanFacade salesmanFacade;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = (String) request.getSession().getAttribute("username");
        if (username == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        Salesman salesman = salesmanFacade.findByUsername(username);
        request.setAttribute("salesman", salesman);
        request.getRequestDispatcher("editSalesmanProfile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = (String) request.getSession().getAttribute("username");
        if (username == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Salesman salesman = salesmanFacade.findByUsername(username);
        salesman.setName(request.getParameter("name"));
        salesman.setPassword(request.getParameter("password"));

        salesmanFacade.edit(salesman);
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
