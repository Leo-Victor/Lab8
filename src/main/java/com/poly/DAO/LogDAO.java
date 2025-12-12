package com.poly.DAO;

import com.poly.enity.Log;
import jakarta.persistence.EntityManager;
import jakarta.persistence.Persistence;

public class LogDAO {
    private EntityManager getEntityManager() {
        return Persistence.createEntityManagerFactory("PolyOE").createEntityManager();
    }

    public void create(Log log) {
        EntityManager em = getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(log);
            em.getTransaction().commit();
        } catch (Exception e) {
            em.getTransaction().rollback();
            e.printStackTrace();
        } finally {
            em.close();
        }
    }
}
