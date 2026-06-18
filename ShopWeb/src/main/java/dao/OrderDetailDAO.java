package dao;

import entity.OrderDetail;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;
import util.JpaUtil;
import java.util.List;

public class OrderDetailDAO {

    public List<OrderDetail> findByOrderId(Integer orderId) {
        try (EntityManager em = JpaUtil.getEntityManager()) {
            TypedQuery<OrderDetail> query = em.createQuery("FROM OrderDetail WHERE order.id = :orderId", OrderDetail.class);
            query.setParameter("orderId", orderId);
            return query.getResultList();
        }
    }

    public void insert(OrderDetail orderDetail) {
        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction trans = em.getTransaction();
        try {
            trans.begin();
            em.persist(orderDetail);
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
