/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.carsalessystem.servlet;

import com.carsalessystem.entity.Customer;
import com.carsalessystem.entity.Feedback;
import com.carsalessystem.entity.Sale;
import com.carsalessystem.session.FeedbackFacade;
import com.carsalessystem.session.SaleFacade;
import java.io.IOException;
import java.time.LocalDateTime;
import java.util.List;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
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
@WebServlet(name = "GiveFeedback", urlPatterns = {"/GiveFeedback"})
public class GiveFeedback extends HttpServlet {

    @EJB
    private FeedbackFacade feedbackFacade;
    @EJB
    private SaleFacade saleFacade;

    // Sentiment analysis keywords (moved inside the servlet)
    private static final String[] POSITIVE_WORDS = {
        "good", "great", "excellent", "awesome", "fantastic", 
        "wonderful", "perfect", "happy", "satisfied", "love",
        "amazing", "best", "recommend", "pleased", "impressed"
    };
    
    private static final String[] NEGATIVE_WORDS = {
        "bad", "poor", "terrible", "awful", "horrible",
        "disappointed", "worst", "hate", "unhappy", "angry",
        "frustrated", "broken", "issue", "problem", "complaint"
    };

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Customer customer = (Customer) session.getAttribute("loggedInCustomer");

        if (customer == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            List<Sale> sales = saleFacade.findByCustomerId(customer.getId());
            if (sales == null || sales.isEmpty()) {
                request.setAttribute("error", "No purchases found to provide feedback for");
            }
            request.setAttribute("sales", sales);
            request.getRequestDispatcher("giveFeedback.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Error retrieving your purchases: " + e.getMessage());
            request.getRequestDispatcher("dashboardCustomer.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Customer customer = (Customer) session.getAttribute("loggedInCustomer");

        if (customer == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            String content = request.getParameter("feedback");
            int rating = Integer.parseInt(request.getParameter("rating"));
            Long saleId = Long.parseLong(request.getParameter("saleId"));

            Sale sale = saleFacade.find(saleId);
            if (sale == null) {
                throw new ServletException("Invalid sale selected");
            }

            Feedback fb = new Feedback();
            fb.setCustomer(customer);
            fb.setSale(sale);
            fb.setContent(content);
            fb.setRating(rating);
            fb.setTimestamp(LocalDateTime.now());
            
            // Perform and set sentiment analysis
            String sentiment = analyzeSentiment(content, rating);
            fb.setSentiment(sentiment); // Make sure this line is present

            feedbackFacade.create(fb); // This should persist the sentiment

            request.setAttribute("message", "Thank you for your feedback!");
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid rating format");
        } catch (Exception e) {
            request.setAttribute("error", "Error submitting feedback: " + e.getMessage());
        }

        RequestDispatcher rd = request.getRequestDispatcher("dashboardCustomer.jsp");
        rd.forward(request, response);
    }

    // Sentiment analysis method
    private String analyzeSentiment(String text, int rating) {
        if (text == null || text.trim().isEmpty()) {
            return "Neutral";
        }
        
        String lowerText = text.toLowerCase();
        int positiveCount = 0;
        int negativeCount = 0;
        
        // Count positive words
        for (String word : POSITIVE_WORDS) {
            if (lowerText.contains(word)) {
                positiveCount++;
            }
        }
        
        // Count negative words
        for (String word : NEGATIVE_WORDS) {
            if (lowerText.contains(word)) {
                negativeCount++;
            }
        }
        
        // Consider rating in the analysis
        if (rating >= 4) {
            positiveCount += 2;
        } else if (rating <= 2) {
            negativeCount += 2;
        }
        
        // Determine sentiment
        if (positiveCount > negativeCount) {
            return "Positive";
        } else if (negativeCount > positiveCount) {
            return "Negative";
        } else {
            return "Neutral";
        }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
