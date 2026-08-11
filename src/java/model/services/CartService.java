package model.services;

import java.util.Date;
import java.util.List;
import javax.persistence.EntityManager;
import javax.persistence.TypedQuery;
import model.entities.Accounts;
import model.entities.Cart;
import model.entities.Products;
import utilities.JPAUtil;

public class CartService {

    /* lấy toàn bộ cart */
    public List<Cart> getAll() {

        EntityManager em = JPAUtil.getEntityManager();

        try {

            return em.createQuery(
                    "SELECT c FROM Cart c",
                    Cart.class
            ).getResultList();

        } finally {
            em.close();
        }
    }

    /* lấy cart theo account */
    public List<Cart> getCartByAccount(String account) {

        EntityManager em = JPAUtil.getEntityManager();

        try {

            TypedQuery<Cart> q = em.createQuery(
                    "SELECT c FROM Cart c WHERE c.account.account = :acc",
                    Cart.class
            );

            q.setParameter("acc", account);

            return q.getResultList();

        } finally {
            em.close();
        }

    }

    
    public int countCart(String account) {

        EntityManager em = JPAUtil.getEntityManager();

        try {

            Long total = em.createQuery(
                    "SELECT SUM(c.quantity) FROM Cart c WHERE c.account.account = :acc",
                    Long.class
            )
                    .setParameter("acc", account)
                    .getSingleResult();

            return total == null ? 0 : total.intValue();

        } finally {
            em.close();
        }
    }

    
    public void addToCart(Accounts acc, Products product, int quantity) {

        EntityManager em = JPAUtil.getEntityManager();

        try {

            em.getTransaction().begin();

            
            TypedQuery<Cart> q = em.createQuery(
                    "SELECT c FROM Cart c WHERE c.account.account = :acc AND c.productId.productId = :pid",
                    Cart.class
            );

            q.setParameter("acc", acc.getAccount());
            q.setParameter("pid", product.getProductId());

            List<Cart> list = q.getResultList();

            if (!list.isEmpty()) {

                
                Cart c = list.get(0);

                c.setQuantity(c.getQuantity() + quantity);

                em.merge(c);

            } else {

               
                Cart cart = new Cart();

                cart.setAccount(acc);

                cart.setProductId(product);

                cart.setQuantity(quantity);

                cart.setAddedDate(new Date());

                em.persist(cart);
            }

            em.getTransaction().commit();

        } finally {
            em.close();
        }

    }

    
    public void updateQuantity(int cartId, int quantity) {

        EntityManager em = JPAUtil.getEntityManager();

        try {

            em.getTransaction().begin();

            Cart cart = em.find(Cart.class, cartId);

            if (cart != null) {

                cart.setQuantity(quantity);

                em.merge(cart);

            }

            em.getTransaction().commit();

        } finally {
            em.close();
        }

    }

    
    public void removeCart(int cartId) {

        EntityManager em = JPAUtil.getEntityManager();

        try {

            em.getTransaction().begin();

            Cart cart = em.find(Cart.class, cartId);

            if (cart != null) {
                em.remove(cart);
            }

            em.getTransaction().commit();

        } finally {
            em.close();
        }

    }

   
    public void clearCart(String account) {

        EntityManager em = JPAUtil.getEntityManager();

        try {

            em.getTransaction().begin();

            em.createQuery(
                    "DELETE FROM Cart c WHERE c.account.account = :acc"
            )
                    .setParameter("acc", account)
                    .executeUpdate();

            em.getTransaction().commit();

        } finally {
            em.close();
        }

    }

}
