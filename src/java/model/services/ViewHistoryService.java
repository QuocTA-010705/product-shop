
package model.services;

import java.util.Date;
import java.util.List;
import javax.persistence.EntityManager;
import javax.persistence.TypedQuery;

import model.entities.Accounts;
import model.entities.Products;
import model.entities.ViewHistory;
import utilities.JPAUtil;

public class ViewHistoryService {

    public void saveView(Accounts acc, Products product) {

        EntityManager em = JPAUtil.getEntityManager();

        try {

            em.getTransaction().begin();

            ViewHistory vh = new ViewHistory();

            vh.setAccount(acc);
            vh.setProductId(product);
            vh.setViewedDate(new Date());

            em.persist(vh);

            em.getTransaction().commit();

        } catch (Exception e) {

            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }

            e.printStackTrace();

        } finally {

            em.close();
        }
    }

    public List<ViewHistory> getRecentViews(String account) {

        EntityManager em = JPAUtil.getEntityManager();

        try {

            TypedQuery<ViewHistory> query =
                    em.createQuery(
                            "SELECT v FROM ViewHistory v WHERE v.account.account = :acc ORDER BY v.viewedDate DESC",
                            ViewHistory.class);

            query.setParameter("acc", account);
            query.setMaxResults(10);

            return query.getResultList();

        } finally {

            em.close();
        }
    }
}
