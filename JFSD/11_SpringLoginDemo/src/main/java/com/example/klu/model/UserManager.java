package com.example.klu.model;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.klu.repository.UserRepository;

@Service
public class UserManager 
{
	//dependency injection
	@Autowired
	UserRepository ur;
	
	public String userValidate(User u) {
		if(ur.validate(u.username,u.password).compareTo("1")==0) {
			return "Authorised user";
		}
		else {
			return "Unauthorised User";
		}
	}
	
}
