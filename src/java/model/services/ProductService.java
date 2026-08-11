/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.services;

import java.util.ArrayList;
import java.util.List;
import javax.persistence.EntityManager;
import javax.persistence.TypedQuery;
import model.entities.Products;
import utilities.JPAUtil;

/**
 *
 * @author DELL
 */
public class ProductService {

    public List<Products> getAll() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("Select p From Products p", Products.class).getResultList();
        } finally {
            em.close();
        }
    }

    public List<Products> findByCategory(Integer id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Products> q
                    = em.createQuery("Select p From Products p Where p.typeId.typeId = :id", Products.class);
            q.setParameter("id", id);
            return q.getResultList();
        } finally {
            em.close();
        }
    }

    public List<Products> getFeaturedProducts() {

        EntityManager em = JPAUtil.getEntityManager();

        try {

            return em.createQuery(
                    "SELECT p FROM Products p ORDER BY p.productId",
                    Products.class
            ).setMaxResults(4).getResultList();

        } finally {
            em.close();
        }
    }

    public List<Products> getBestSeller() {

        EntityManager em = JPAUtil.getEntityManager();

        try {

            return em.createQuery(
                    "SELECT p FROM Products p ORDER BY p.price DESC",
                    Products.class
            ).setMaxResults(4).getResultList();

        } finally {
            em.close();
        }
    }

    public List<Products> searchList(String input) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Products> l
                    = em.createQuery("Select p From Products p Where Lower(p.productName) Like :input", Products.class);
            l.setParameter("input", "%" + input.toLowerCase() + "%");
            return l.getResultList();
        } finally {
            em.close();
        }
    }

    public List<Products> filterProducts(String minPrice,
            String maxPrice,
            String discount,
            String sortPrice) {

        EntityManager em = JPAUtil.getEntityManager();

        try {

            String jpql = "SELECT p FROM Products p WHERE 1=1";

            if (minPrice != null && !minPrice.isEmpty()) {
                jpql += " AND p.price >= :minPrice";
            }

            if (maxPrice != null && !maxPrice.isEmpty()) {
                jpql += " AND p.price <= :maxPrice";
            }

            if (discount != null) {
                jpql += " AND p.discount > 0";
            }

            if (sortPrice != null) {

                if (sortPrice.equals("asc")) {
                    jpql += " ORDER BY p.price ASC";
                }

                if (sortPrice.equals("desc")) {
                    jpql += " ORDER BY p.price DESC";
                }

            }

            TypedQuery<Products> query = em.createQuery(jpql, Products.class);

            if (minPrice != null && !minPrice.isEmpty()) {
                query.setParameter("minPrice", Double.parseDouble(minPrice));
            }

            if (maxPrice != null && !maxPrice.isEmpty()) {
                query.setParameter("maxPrice", Double.parseDouble(maxPrice));
            }

            return query.getResultList();

        } finally {
            em.close();
        }

    }

    public boolean update(Products input) {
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

    public Products findById(String id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(Products.class, id);
        } finally {
            em.close();
        }
    }

    public boolean create(Products p) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(p);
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
            Products p = em.find(Products.class, id);
            if (p == null) {
                return false;
            }

            em.remove(p);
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
