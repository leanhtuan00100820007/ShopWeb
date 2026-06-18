package dao;

import entity.Role;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.NoResultException;
import util.JpaUtil;
import java.util.List;

public class RoleDAO {

    public List<Role> findAll() {
        try (EntityManager em = JpaUtil.getEntityManager()) {
            return em.createQuery("FROM Role", Role.class).getResultList();
        }
    }

    public Role findById(Integer id) {
        try (EntityManager em = JpaUtil.getEntityManager()) {
            return em.find(Role.class, id);
        }
    }

    public Role findByName(String name) {
        try (EntityManager em = JpaUtil.getEntityManager()) {
            return em.createQuery("FROM Role WHERE name = :name", Role.class)
                    .setParameter("name", name)
                    .getSingleResult();
        } catch (NoResultException e) {
            return null;
        }
    }

    public void insert(Role role) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction trans = em.getTransaction();
        try {
            trans.begin();
            em.persist(role);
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
