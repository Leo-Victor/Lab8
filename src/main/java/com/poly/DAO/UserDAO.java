package com.poly.DAO;

import com.poly.enity.User;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class UserDAO {
    EntityManagerFactory factory = Persistence.createEntityManagerFactory("PolyOE");

    public User findById(String id) {
        EntityManager em = factory.createEntityManager();
        try {
            // Tìm User theo khóa chính (ID)
            return em.find(User.class, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        } finally {
            em.close();
        }
    }
}