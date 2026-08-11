/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.services;

import java.util.List;
import javax.persistence.EntityManager;
import model.entities.Accounts;
import utilities.JPAUtil;

/**
 *
 * @author DELL
 */
public class AccountService {

    public Accounts login(String user, String pass) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("Select a From Accounts a Where a.account = :u And a.pass = :p",
                    Accounts.class)
                    .setParameter("u", user)
                    .setParameter("p", pass)
                    .getResultStream()
                    .findFirst()
                    .orElse(null);
        } finally {
            em.close();
        }

    }

    public List<Accounts> getAll() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("Select a From Accounts a", Accounts.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public Accounts findById(String id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(Accounts.class, id);
        } finally {
            em.close();
        }
    }
    
     public boolean create(Accounts acc) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(acc);
            em.getTransaction().commit();
            return true;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            return false;
        } finally {
            em.close();
        }
    }

    public boolean toggleActive(String id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();

            Accounts a = em.find(Accounts.class, id);
            if (a == null) {
                return false;
            }

            boolean current = (a.getIsUse() != null) ? a.getIsUse() : true;
            a.setIsUse(!current);
            em.getTransaction().commit();
            return true;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            return false;
        } finally {
            em.close();;
        }
    }

    public boolean update(Accounts input) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.merge(input);
            em.getTransaction().commit();
            return true;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            return false;
        } finally {
            em.close();
        }
    }

    public boolean delete(String id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            Accounts acc = em.find(Accounts.class, id);
            if (acc == null) {
                return false;
            }

            em.remove(acc); 
            em.getTransaction().commit();
            return true;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            return false;
        } finally {
            em.close();
        }
    }
}
