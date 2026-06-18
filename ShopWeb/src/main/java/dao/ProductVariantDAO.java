package dao;

import entity.ProductVariant;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;
import util.JpaUtil;
import java.util.List;

public class ProductVariantDAO {

    public List<ProductVariant> findByProductId(Integer productId) {
        try (EntityManager em = JpaUtil.getEntityManager()) {
            TypedQuery<ProductVariant> query = em.createQuery("FROM ProductVariant WHERE product.id = :prodId AND status = true", ProductVariant.class);
            query.setParameter("prodId", productId);
            return query.getResultList();
        }
    }

    public ProductVariant findById(Integer id) {
        try (EntityManager em = JpaUtil.getEntityManager()) {
            return em.find(ProductVariant.class, id);
        }
    }

    public void insert(ProductVariant variant) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction trans = em.getTransaction();
        try {
            trans.begin();
            em.persist(variant);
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

    public void update(ProductVariant variant) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction trans = em.getTransaction();
        try {
            trans.begin();
            em.merge(variant);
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

    public void softDelete(Integer id) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction trans = em.getTransaction();
        try {
            trans.begin();
            ProductVariant variant = em.find(ProductVariant.class, id);
            if (variant != null) {
                variant.setStatus(false);
                em.merge(variant);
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
