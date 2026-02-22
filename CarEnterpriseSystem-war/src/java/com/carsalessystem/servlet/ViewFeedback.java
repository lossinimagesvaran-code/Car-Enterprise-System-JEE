/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.carsalessystem.servlet;

import com.carsalessystem.entity.Feedback;
import com.carsalessystem.session.FeedbackFacade;
import java.io.IOException;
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
@WebServlet(name = "ViewFeedback", urlPatterns = {"/ViewFeedback"})
public class ViewFeedback extends HttpServlet {

    @EJB
    private FeedbackFacade feedbackFacade;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String sentimentFilter = request.getParameter("sentiment");
        List<Feedback> list;
        
        if (sentimentFilter != null && !sentimentFilter.isEmpty()) {
            list = feedbackFacade.findBySentiment(sentimentFilter);
        } else {
            list = feedbackFacade.findAllOrdered();
        }
        
        request.setAttribute("feedbackList", list);
        request.getRequestDispatcher("viewFeedback.jsp").forward(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}
