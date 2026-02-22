/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.carsalessystem.session;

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
public class SalesmanFacade extends AbstractFacade<Salesman> {

    @PersistenceContext(unitName = "CarEnterpriseSystem-ejbPU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public SalesmanFacade() {
        super(Salesman.class);
    }
    /**
     *
     * @param username
     * @return
     */
    public Salesman findByUsername(String username) {
    try {
        return getEntityManager()
                .createQuery("SELECT s FROM Salesman s WHERE s.username = :username", Salesman.class)
                .setParameter("username", username)
                .getSingleResult();
    } catch (NoResultException e) {
        return null;
    }
}
    
}
