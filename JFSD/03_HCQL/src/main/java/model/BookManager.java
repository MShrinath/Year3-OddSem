package model;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

import jakarta.persistence.TypedQuery;
import jakarta.persistence.criteria.CriteriaBuilder;
import jakarta.persistence.criteria.CriteriaQuery;
import jakarta.persistence.criteria.Root;

public class BookManager {
	
	public List<Book> getData()throws Exception
	{
		List<Book> blist = null;
		
		SessionFactory sf = new Configuration().configure().buildSessionFactory();
		Session s = sf.openSession();
		
		s.getTransaction().begin();
		CriteriaBuilder cb = s.getCriteriaBuilder();
		CriteriaQuery<Book> cr = cb.createQuery(Book.class);
		Root<Book> root = cr.from(Book.class);
		//cr.select(root); //Get All
		//cr.select(root).where(cb.gt(root.get("id"), 2)); //ID Greater then 2
		//cr.select(root).where(cb.like(root.get("name"), "%OO%")); Based on Pattern
		cr.select(root).where(cb.between(root.get("price"), 200, 300)); //Range 
		
		TypedQuery<Book> qry = s.createQuery(cr);
		blist = qry.getResultList();
		s.getTransaction().commit();
		
		s.close();
		sf.close();
		return blist;
	}
}
