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
@WebServlet(name = "ApproveSalesman", urlPatterns = {"/ApproveSalesman"})
public class ApproveSalesman extends HttpServlet {

    @EJB
    private SalesmanFacade salesmanFacade;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Forward to the approval page
        List<Salesman> pendingSalesmen = salesmanFacade.findAll().stream()
            .filter(s -> "pending".equals(s.getStatus()))
            .collect(Collectors.toList());
        request.setAttribute("salesmanList", pendingSalesmen);
        request.getRequestDispatcher("approveSalesman.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Long id = Long.parseLong(request.getParameter("id"));
        Salesman s = salesmanFacade.find(id);
        if (s != null) {
            s.setStatus("approved");
            salesmanFacade.edit(s);
            request.getSession().setAttribute("message", "Salesman approved successfully!");
        }
        response.sendRedirect("ApproveSalesman");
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
