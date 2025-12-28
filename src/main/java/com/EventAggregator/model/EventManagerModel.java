package com.EventAggregator.model;

import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;

import org.springframework.stereotype.Component;

@Entity
@Table(name="event_manager_tbl")
@Component
public class EventManagerModel {
	@Id
	private String manager_email;
	private String manager_password;
	private String manager_name;
	private String manager_status;
	public String getManager_email() {
		return manager_email;
	}
	public void setManager_email(String manager_email) {
		this.manager_email = manager_email;
	}
	public String getManager_password() {
		return manager_password;
	}
	public void setManager_password(String manager_password) {
		this.manager_password = manager_password;
	}
	public String getManager_name() {
		return manager_name;
	}
	public void setManager_name(String manager_name) {
		this.manager_name = manager_name;
	}
	public String getManager_status() {
		return manager_status;
	}
	public void setManager_status(String manager_status) {
		this.manager_status = manager_status;
	}
	public EventManagerModel(String manager_email, String manager_password, String manager_name,
			String manager_status) {
		super();
		this.manager_email = manager_email;
		this.manager_password = manager_password;
		this.manager_name = manager_name;
		this.manager_status = manager_status;
	}
	public EventManagerModel() {
		super();
		// TODO Auto-generated constructor stub
	}
	@Override
	public String toString() {
		return "EventManagerModel [manager_email=" + manager_email + ", manager_password=" + manager_password
				+ ", manager_name=" + manager_name + ", manager_status=" + manager_status + "]";
	}
	
	
}
