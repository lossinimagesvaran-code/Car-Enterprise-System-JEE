///*
// * To change this license header, choose License Headers in Project Properties.
// * To change this template file, choose Tools | Templates
// * and open the template in the editor.
// */
//package com.carsalessystem.servlet;
//
//import com.carsalessystem.entity.*;
//import com.carsalessystem.session.*;
//import com.itextpdf.text.*;
//import com.itextpdf.text.pdf.*;
//import javax.ejb.EJB;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.*;
//import java.io.*;
//import java.util.*;
//import java.util.stream.Collectors;
//import org.w3c.dom.Document;
//
///**
// *
// * @author Lossini
// */
//@WebServlet(name = "GeneratePDFReport", urlPatterns = {"/GeneratePDFReport"})
//public class GeneratePDFReport extends HttpServlet {
//
//    @EJB
//    private SaleFacade saleFacade;
//
//    @EJB
//    private CarFacade carFacade;
//
//    @EJB
//    private PaymentFacade paymentFacade;
//
//    @EJB
//    private FeedbackFacade feedbackFacade;
//
//    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
//        response.setContentType("application/pdf");
//        response.setHeader("Content-Disposition", "attachment; filename=report.pdf");
//        Document document = new Document();
//        PdfWriter.getInstance(document, response.getOutputStream());
//
//        document.open();
//        document.add(new Paragraph("Car Sales System Report"));
//        document.add(new Paragraph("Generated on: " + new Date()));
//        document.add(new Paragraph(" "));
//
//        // Sales per Salesman
//        Map<String, Integer> salesMap = new HashMap<>();
//        for (Sale s : saleFacade.findAll()) {
//            if (s.getSalesman() != null) {
//                String username = s.getSalesman().getUsername();
//                salesMap.put(username, salesMap.getOrDefault(username, 0) + 1);
//            }
//        }
//
//        document.add(new Paragraph("Sales Per Salesman:"));
//        for (Map.Entry<String, Integer> entry : salesMap.entrySet()) {
//            document.add(new Paragraph(entry.getKey() + ": " + entry.getValue()));
//        }
//
//        document.add(new Paragraph(" "));
//
//        // Car status
//        Map<String, Long> carStatusCounts = carFacade.findAll().stream()
//            .collect(Collectors.groupingBy(Car::getStatus, Collectors.counting()));
//        document.add(new Paragraph("Car Status Counts:"));
//        for (Map.Entry<String, Long> entry : carStatusCounts.entrySet()) {
//            document.add(new Paragraph(entry.getKey() + ": " + entry.getValue()));
//        }
//
//        document.add(new Paragraph(" "));
//
//        // Payment total
//        double total = paymentFacade.findAll().stream()
//            .mapToDouble(Payment::getAmount).sum();
//        document.add(new Paragraph("Total Payment Amount: RM " + total));
//
//        document.add(new Paragraph(" "));
//
//        // Feedback average
//        List<Feedback> feedbacks = feedbackFacade.findAll();
//        double avg = feedbacks.isEmpty() ? 0 :
//            feedbacks.stream().mapToInt(Feedback::getRating).average().orElse(0);
//        document.add(new Paragraph("Average Rating: " + avg));
//
//        document.close();
//    }
//
//    /**
//     * Returns a short description of the servlet.
//     *
//     * @return a String containing servlet description
//     */
//    @Override
//    public String getServletInfo() {
//        return "Short description";
//    }// </editor-fold>
//
//}
