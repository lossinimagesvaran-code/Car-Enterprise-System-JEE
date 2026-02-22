/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.carsalessystem.servlet;

import com.carsalessystem.entity.Salesman;
import com.carsalessystem.session.SalesmanFacade;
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
@WebServlet(name = "SearchSalesman", urlPatterns = {"/SearchSalesman"})
public class SearchSalesman extends HttpServlet {

    @EJB
    private SalesmanFacade salesmanFacade;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Show all salesmen by default
        request.setAttribute("salesmanList", salesmanFacade.findAll());
        request.getRequestDispatcher("approveSalesman.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String keyword = request.getParameter("keyword").toLowerCase();
        List<Salesman> list = salesmanFacade.findAll().stream()
            .filter(s -> s.getUsername().toLowerCase().contains(keyword) || 
                        s.getName().toLowerCase().contains(keyword))
            .collect(Collectors.toList());
        request.setAttribute("salesmanList", list);
        request.getRequestDispatcher("approveSalesman.jsp").forward(request, response);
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
