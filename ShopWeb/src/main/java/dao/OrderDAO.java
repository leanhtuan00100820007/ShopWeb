package dao;

import entity.Order;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;
import util.JpaUtil;
import java.util.List;

public class OrderDAO {

    public List<Order> findAll() {
        try (EntityManager em = JpaUtil.getEntityManager()) {
            return em.createQuery("FROM Order ORDER BY createdAt DESC", Order.class).getResultList();
        }
    }

    public Order findById(Integer id) {
        try (EntityManager em = JpaUtil.getEntityManager()) {
            return em.find(Order.class, id);
        }
    }

    public List<Order> findByUser(Integer userId) {
        try (EntityManager em = JpaUtil.getEntityManager()) {
            TypedQuery<Order> query = em.createQuery("FROM Order WHERE user.id = :userId ORDER BY createdAt DESC", Order.class);
            query.setParameter("userId", userId);
            return query.getResultList();
        }
    }

    public void insert(Order order) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction trans = em.getTransaction();
        try {
            trans.begin();
            em.persist(order);
            trans.commit();
        } catch (Exception e) {
            if (trans.isActive()) {
                trans.rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }

    public void update(Order order) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction trans = em.getTransaction();
        try {
            trans.begin();
            em.merge(order);
            trans.commit();
        } catch (Exception e) {
            if (trans.isActive()) {
                trans.rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }
}
