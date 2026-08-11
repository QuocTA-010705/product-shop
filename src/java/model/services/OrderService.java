package model.services;

import java.util.Date;
import java.util.List;
import javax.persistence.EntityManager;
import javax.persistence.TypedQuery;
import model.entities.*;
import utilities.JPAUtil;

public class OrderService {

    public void createSingleOrder(Accounts acc,
            Products product,
            int quantity,
            String name,
            String addr,
            String phone) {

        EntityManager em = JPAUtil.getEntityManager();

        try {

            em.getTransaction().begin();

            /* tạo order */
            String orderId = "ORD" + System.currentTimeMillis();

            Orders order = new Orders();

            order.setOrderId(orderId);
            order.setCustName(name);
            order.setCustAddr(addr);
            order.setCustPhone(phone);
            order.setDeliveDate(new Date());
            order.setOrdState(0);
            order.setAccount(acc);

            int total = product.getPrice() * quantity;

            order.setTotalValue(total);

            /* persist order trước */
            em.persist(order);

            /* tạo order detail */
            OrderDetailsPK pk
                    = new OrderDetailsPK(orderId, product.getProductId());

            OrderDetails detail = new OrderDetails();

            detail.setOrderDetailsPK(pk);
            detail.setOrders(order);
            detail.setProducts(product);

            detail.setQuantity(quantity);
            detail.setPrice(product.getPrice());
            detail.setDiscount(product.getDiscount());

            em.persist(detail);

            em.getTransaction().commit();

        } finally {
            em.close();
        }

    }
    public List<Orders> getAll(String a){
        EntityManager em = JPAUtil.getEntityManager();
        try {   
            return em.createQuery("Select o From Orders o Where o.account.account= :a ", Orders.class)
                    .setParameter("a", a).getResultList();
           
        } catch(Exception e){
            return null;
        }
        finally {
            em.close();
        }
        
    }
    public List<OrderDetails> getAllOrdersDetails(String id){
        EntityManager em = JPAUtil.getEntityManager();
        try {   
            return em.createQuery("Select o From OrderDetails o Where o.orderDetailsPK.orderId= :a ", OrderDetails.class)
                    .setParameter("a", id).getResultList();
           
        } catch(Exception e){
            return null;
        }
        finally {
            em.close();
        }
    }

    public void createCartOrder(Accounts acc,
            String name,
            String addr,
            String phone) {

        EntityManager em = JPAUtil.getEntityManager();

        try {

            em.getTransaction().begin();

            String orderId = "ORD" + System.currentTimeMillis();

            Orders order = new Orders();

            order.setOrderId(orderId);  

            order.setCustName(name);
            order.setCustAddr(addr);
            order.setCustPhone(phone);
            order.setDeliveDate(new Date());
            order.setOrdState(0);
            order.setAccount(acc);

            TypedQuery<Cart> q = em.createQuery(
                    "SELECT c FROM Cart c WHERE c.account.account=:acc",
                    Cart.class
            );

            q.setParameter("acc", acc.getAccount());

            List<Cart> cartList = q.getResultList();

            int total = 0;

            for (Cart c : cartList) {

                Products p = c.getProductId();

                OrderDetailsPK pk
                        = new OrderDetailsPK(orderId, p.getProductId());

                OrderDetails d = new OrderDetails();

                d.setOrderDetailsPK(pk);
                d.setOrders(order);
                d.setProducts(p);

                d.setQuantity(c.getQuantity());
                d.setPrice(p.getPrice());
                d.setDiscount(p.getDiscount());

                total += p.getPrice() * c.getQuantity();

                em.persist(d);
            }

            order.setTotalValue(total);

            em.persist(order);

            em.createQuery(
                    "DELETE FROM Cart c WHERE c.account.account=:acc")
                    .setParameter("acc", acc.getAccount())
                    .executeUpdate();

            em.getTransaction().commit();

        } finally {
            em.close();
        }

    }

}
