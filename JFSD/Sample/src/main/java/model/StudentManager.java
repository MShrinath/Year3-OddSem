package model;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;


public class StudentManager {
	
	public String addStudent(Student s) throws Exception {
		
		SessionFactory SF =  new Configuration().configure().buildSessionFactory();
		Session SES = SF.openSession();
		SES.getTransaction().begin();
		SES.persist(s);
		SES.getTransaction().commit();
		SES.close();
		SF.close();
		
		return "Student Data Added Successfully	";
	}
	
}
