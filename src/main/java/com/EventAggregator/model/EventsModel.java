package com.EventAggregator.model;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

import org.springframework.stereotype.Component;

@Entity
@Table(name="event_tbl")
@Component
public class EventsModel {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int event_id;
	private String title;
	private String type;
	private String description;
	private String location;
	private String source;
	private String domanin;
	private String startDate;
	private String endDate;
	private String regDeadline;
	private String manager_email;
	public int getEvent_id() {
		return event_id;
	}
	public void setEvent_id(int event_id) {
		this.event_id = event_id;
	}
	public String getTitle() {
		return title;
	}
	public void setTitle(String title) {
		this.title = title;
	}
	public String getType() {
		return type;
	}
	public void setType(String type) {
		this.type = type;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public String getLocation() {
		return location;
	}
	public void setLocation(String location) {
		this.location = location;
	}
	public String getSource() {
		return source;
	}
	public void setSource(String source) {
		this.source = source;
	}
	public String getDomanin() {
		return domanin;
	}
	public void setDomanin(String domanin) {
		this.domanin = domanin;
	}
	public String getStartDate() {
		return startDate;
	}
	public void setStartDate(String startDate) {
		this.startDate = startDate;
	}
	public String getEndDate() {
		return endDate;
	}
	public void setEndDate(String endDate) {
		this.endDate = endDate;
	}
	public String getRegDeadline() {
		return regDeadline;
	}
	public void setRegDeadline(String regDeadline) {
		this.regDeadline = regDeadline;
	}
	public String getManager_email() {
		return manager_email;
	}
	public void setManager_email(String manager_email) {
		this.manager_email = manager_email;
	}
	public EventsModel(int event_id, String title, String type, String description, String location, String source,
			String domanin, String startDate, String endDate, String regDeadline, String manager_email) {
		super();
		this.event_id = event_id;
		this.title = title;
		this.type = type;
		this.description = description;
		this.location = location;
		this.source = source;
		this.domanin = domanin;
		this.startDate = startDate;
		this.endDate = endDate;
		this.regDeadline = regDeadline;
		this.manager_email = manager_email;
	}
	public EventsModel() {
		super();
		// TODO Auto-generated constructor stub
	}
	@Override
	public String toString() {
		return "EventsModel [event_id=" + event_id + ", title=" + title + ", type=" + type + ", description="
				+ description + ", location=" + location + ", source=" + source + ", domanin=" + domanin
				+ ", startDate=" + startDate + ", endDate=" + endDate + ", regDeadline=" + regDeadline
				+ ", manager_email=" + manager_email + "]";
	}
	
	
	
}
