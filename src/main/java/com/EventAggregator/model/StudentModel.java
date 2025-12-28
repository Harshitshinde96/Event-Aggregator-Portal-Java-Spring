package com.EventAggregator.model;

import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;

import org.springframework.stereotype.Component;

@Entity
@Table(name="student_tbl")
@Component
public class StudentModel {
	@Id
	private String stud_email;
	private String stud_password;
	private String stud_name;
	private String stud_status;
	public String getStud_email() {
		return stud_email;
	}
	public void setStud_email(String stud_email) {
		this.stud_email = stud_email;
	}
	public String getStud_password() {
		return stud_password;
	}
	public void setStud_password(String stud_password) {
		this.stud_password = stud_password;
	}
	public String getStud_name() {
		return stud_name;
	}
	public void setStud_name(String stud_name) {
		this.stud_name = stud_name;
	}
	public String getStud_status() {
		return stud_status;
	}
	public void setStud_status(String stud_status) {
		this.stud_status = stud_status;
	}
	public StudentModel(String stud_email, String stud_password, String stud_name, String stud_status) {
		super();
		this.stud_email = stud_email;
		this.stud_password = stud_password;
		this.stud_name = stud_name;
		this.stud_status = stud_status;
	}
	public StudentModel() {
		super();
		// TODO Auto-generated constructor stub
	}
	@Override
	public String toString() {
		return "StudentModel [stud_email=" + stud_email + ", stud_password=" + stud_password + ", stud_name="
				+ stud_name + ", stud_status=" + stud_status + "]";
	}
	
	
}
