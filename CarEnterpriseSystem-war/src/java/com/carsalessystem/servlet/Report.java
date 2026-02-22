/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.carsalessystem.servlet;

import com.carsalessystem.entity.Car;
import com.carsalessystem.entity.Feedback;
import com.carsalessystem.entity.Payment;
import com.carsalessystem.entity.Sale;
import com.carsalessystem.session.CarFacade;
import com.carsalessystem.session.FeedbackFacade;
import com.carsalessystem.session.PaymentFacade;
import com.carsalessystem.session.SaleFacade;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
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
@WebServlet(name = "Report", urlPatterns = {"/Report"})
public class Report extends HttpServlet {

    @EJB
    private FeedbackFacade feedbackFacade;

    @EJB
    private PaymentFacade paymentFacade;

    @EJB
    private CarFacade carFacade;

    @EJB
    private SaleFacade saleFacade;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Map<String, Object> report = new HashMap<>();

        // Sales per salesman
        Map<String, Integer> salesMap = new HashMap<>();
        saleFacade.findAll().stream().filter((s) -> (s.getSalesman() != null)).map((s) -> s.getSalesman().getUsername()).forEachOrdered((name) -> {
            salesMap.put(name, salesMap.getOrDefault(name, 0) + 1);
        });
        report.put("salesPerSalesman", salesMap);

        // Car status counts
        Map<String, Long> carStatusCounts = carFacade.findAll().stream()
                .collect(Collectors.groupingBy(Car::getStatus, Collectors.counting()));
        report.put("carStatusCounts", carStatusCounts);

        // Total payment amount
        double total = paymentFacade.findAll().stream()
                .mapToDouble(Payment::getAmount).sum();
        report.put("totalPayments", total);

        // Average feedback rating
        List<Feedback> feedbacks = feedbackFacade.findAll();
        double avgRating = feedbacks.isEmpty() ? 0 : feedbacks.stream().mapToInt(Feedback::getRating).average().orElse(0);
        report.put("averageRating", avgRating);

        request.setAttribute("report", report);
        request.getRequestDispatcher("report.jsp").forward(request, response);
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
