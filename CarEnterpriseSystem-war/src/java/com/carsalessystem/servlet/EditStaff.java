/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.carsalessystem.servlet;

import com.carsalessystem.entity.Staff;
import com.carsalessystem.session.StaffFacade;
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
@WebServlet(name = "EditStaff", urlPatterns = {"/EditStaff"})
public class EditStaff extends HttpServlet {

    @EJB
    private StaffFacade staffFacade;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        
        Long id = Long.parseLong(request.getParameter("id"));
        Staff staff = staffFacade.find(id);
        request.setAttribute("staff", staff);
        request.getRequestDispatcher("editStaff.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        Long id = Long.parseLong(request.getParameter("id"));
        Staff staff = staffFacade.find(id);

        staff.setName(request.getParameter("name"));
        staff.setUsername(request.getParameter("username"));
        staff.setPassword(request.getParameter("password"));

        staffFacade.edit(staff);
        response.sendRedirect("ViewStaff");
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
