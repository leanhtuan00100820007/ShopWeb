package dao;

import entity.Product;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;
import util.JpaUtil;
import java.util.List;

public class ProductDAO {

    public List<Product> findAll() {
        try (EntityManager em = JpaUtil.getEntityManager()) {
            return em.createQuery("FROM Product", Product.class).getResultList();
        }
    }

    public List<Product> findActive() {
        try (EntityManager em = JpaUtil.getEntityManager()) {
            return em.createQuery("FROM Product WHERE status = true", Product.class).getResultList();
        }
    }

    public Product findById(Integer id) {
        try (EntityManager em = JpaUtil.getEntityManager()) {
            return em.find(Product.class, id);
        }
    }

    public void insert(Product product) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction trans = em.getTransaction();
        try {
            trans.begin();
            em.persist(product);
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

    public void update(Product product) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction trans = em.getTransaction();
        try {
            trans.begin();
            em.merge(product);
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

    public void delete(Integer id) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction trans = em.getTransaction();
        try {
            trans.begin();
            Product product = em.find(Product.class, id);
            if (product != null) {
                em.remove(product);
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

    public void softDelete(Integer id) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction trans = em.getTransaction();
        try {
            trans.begin();
            Product product = em.find(Product.class, id);
            if (product != null) {
                product.setStatus(false);
                em.merge(product);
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

    // Tìm kiếm theo tên
    public List<Product> findByName(String name) {
        try (EntityManager em = JpaUtil.getEntityManager()) {
            TypedQuery<Product> query = em.createQuery("FROM Product WHERE name LIKE :name AND status = true", Product.class);
            query.setParameter("name", "%" + name + "%");
            return query.getResultList();
        }
    }

    // Lọc theo danh mục
    public List<Product> findByCategory(Integer categoryId) {
        try (EntityManager em = JpaUtil.getEntityManager()) {
            TypedQuery<Product> query = em.createQuery("FROM Product WHERE category.id = :catId AND status = true", Product.class);
            query.setParameter("catId", categoryId);
            return query.getResultList();
        }
    }

    // Lọc theo khoảng giá
    public List<Product> findByPriceRange(Double minPrice, Double maxPrice) {
        try (EntityManager em = JpaUtil.getEntityManager()) {
            TypedQuery<Product> query = em.createQuery("FROM Product WHERE price >= :min AND price <= :max AND status = true", Product.class);
            query.setParameter("min", minPrice);
            query.setParameter("max", maxPrice);
            return query.getResultList();
        }
    }
}
