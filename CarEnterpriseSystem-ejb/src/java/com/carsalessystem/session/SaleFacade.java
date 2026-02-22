/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.carsalessystem.session;

import com.carsalessystem.entity.Customer;
import com.carsalessystem.entity.Sale;
import com.carsalessystem.entity.Salesman;
import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;

/**
 *
 * @author Lossini
 */
@Stateless
public class SaleFacade extends AbstractFacade<Sale> {

    @PersistenceContext(unitName = "CarEnterpriseSystem-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public SaleFacade() {
        super(Sale.class);
    }
    
    public List<Sale> findBySalesman(Salesman salesman) {
        return em.createQuery("SELECT s FROM Sale s WHERE s.salesman = :salesman", Sale.class)
                 .setParameter("salesman", salesman)
                 .getResultList();
    }
    
    public List<Sale> findSalesByCustomer(Customer customer) {
        return em.createQuery("SELECT s FROM Sale s WHERE s.customer = :customer", Sale.class)
                 .setParameter("customer", customer)
                 .getResultList();
    }
    
    public List<Sale> findByCustomerId(Long customerId) {
    return em.createQuery("SELECT s FROM Sale s WHERE s.customer.id = :customerId", Sale.class)
             .setParameter("customerId", customerId)
             .getResultList();
}
    public List<Sale> findBySalesmanAndStatus(Salesman salesman, String status) {
    return em.createQuery(
        "SELECT s FROM Sale s WHERE s.salesman = :salesman AND s.status = :status", Sale.class)
        .setParameter("salesman", salesman)
        .setParameter("status", status)
        .getResultList();
}

public List<Sale> findAvailableForSalesman(Salesman salesman) {
    return em.createQuery(
        "SELECT s FROM Sale s WHERE s.salesman = :salesman AND s.status IN ('booked','pending')", Sale.class)
        .setParameter("salesman", salesman)
        .getResultList();
}
}
