package dao;

import entity.Review;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;
import util.JpaUtil;
import java.util.List;

public class ReviewDAO {

    public List<Review> findAll() {
        try (EntityManager em = JpaUtil.getEntityManager()) {
            return em.createQuery("FROM Review ORDER BY createdAt DESC", Review.class).getResultList();
        }
    }

    public List<Review> findByProductId(Integer productId) {
        try (EntityManager em = JpaUtil.getEntityManager()) {
            TypedQuery<Review> query = em.createQuery("FROM Review WHERE product.id = :prodId AND status = true ORDER BY createdAt DESC", Review.class);
            query.setParameter("prodId", productId);
            return query.getResultList();
        }
    }

    public void insert(Review review) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction trans = em.getTransaction();
        try {
            trans.begin();
            em.persist(review);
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

    public void toggleStatus(Integer id) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction trans = em.getTransaction();
        try {
            trans.begin();
            Review review = em.find(Review.class, id);
            if (review != null) {
                review.setStatus(!review.getStatus());
                em.merge(review);
            }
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
