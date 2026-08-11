/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.services;

import java.util.List;
import javax.persistence.EntityManager;
import javax.persistence.TypedQuery;
import model.entities.Categories;
import sun.font.EAttribute;
import utilities.JPAUtil;

/**
 *
 * @author DELL
 */
public class CategoryService {
    public List<Categories> getAll(){
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("Select c From Categories c", Categories.class).getResultList();
        } finally {
            em.close();
        }
    }
    public boolean create(Categories cat){
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(cat);
            em.getTransaction().commit();
            return true;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) em.getTransaction().rollback();
            return false;
        } finally {
            em.close();
        }
    }
    
    public Categories findById(Integer id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(Categories.class, id);
        } finally {
            em.close();
        }
    }
    public boolean delete(Integer id){
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            
            Categories cat = em.find(Categories.class, id);
            if(cat==null) return false;
            
            em.remove(cat);
            em.getTransaction().commit();
            return true;
        } finally {
            em.close();
        }
    }
    public boolean update(Categories input){
        EntityManager em = JPAUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.merge(input);
            em.getTransaction().commit();
            return true;
        } catch (Exception e){
            if(em.getTransaction().isActive()) em.getTransaction().rollback();;
            return false;
        }
        finally {
            em.close();
        }
    }
    public long countProductByCategory(Integer id){
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Long> q = em.createQuery("Select Count(p) From Products p Where p.typeId.typeId = :id", Long.class);
            q.setParameter("id", id);
            return q.getSingleResult();    
        } finally {
            em.close();
        }
    }
    public Categories findByCategoryNamne(String name){
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(Categories.class, name);
        } finally {
            em.close();
        }
    }
}
