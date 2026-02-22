/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.carsalessystem.session;

import com.carsalessystem.entity.Customer;
import com.carsalessystem.entity.Salesman;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.NoResultException;
import javax.persistence.PersistenceContext;

/**
 *
 * @author Lossini
 */
@Stateless
public class CustomerFacade extends AbstractFacade<Customer> {

    @PersistenceContext(unitName = "CarEnterpriseSystem-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public CustomerFacade() {
        super(Customer.class);
    }

    
    public Customer findByUsername(String username) {
    try {
        return getEntityManager()
                .createQuery("SELECT c FROM Customer c WHERE c.username = :username", Customer.class)
                .setParameter("username", username)
                .getSingleResult();
    } catch (NoResultException e) {
        return null;
    }
}
}

