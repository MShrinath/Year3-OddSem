package com.model;

public class Customer {
    private int id;
    private String name;
    private String mail;
    private String password;
    private int age;
    private String gender;
    private String username;
    private String phoneNumber;

    // Constructors
    public Customer() {
    }

    public Customer(int id, String name, String mail, String password, int age, String gender, String username, String phoneNumber) {
        this.id = id;
        this.name = name;
        this.mail = mail;
        this.password = password;
        this.age = age;
        this.gender = gender;
        this.username = username;
        this.phoneNumber = phoneNumber;
    }

    // Getters and setters (omitted for brevity)

    @Override
    public String toString() {
        return "Customer{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", mail='" + mail + '\'' +
                ", password='" + password + '\'' +
                ", age=" + age +
                ", gender='" + gender + '\'' +
                ", username='" + username + '\'' +
                ", phoneNumber='" + phoneNumber + '\'' +
                '}';
    }

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getMail() {
		return mail;
	}

	public void setMail(String email) {
		this.mail = mail;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public int getAge() {
		return age;
	}

	public void setAge(int age) {
		this.age = age;
	}

	public String getGender() {
		return gender;
	}

	public void setGender(String gender) {
		this.gender = gender;
	}

	public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public String getPhoneNumber() {
		return phoneNumber;
	}

	public void setPhoneNumber(String phoneNumber) {
		this.phoneNumber = phoneNumber;
	}
    
    
}
