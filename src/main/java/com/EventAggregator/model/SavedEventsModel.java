package com.EventAggregator.model;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;
import javax.persistence.Transient;

import org.springframework.stereotype.Component;

@Entity
@Table(name="saved_events_tbl")
@Component
public class SavedEventsModel {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int id;
	private int event_id;
	private String stud_email;
	
	 @Transient // This field is not stored in the database
	 private EventsModel event;

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public int getEvent_id() {
		return event_id;
	}

	public void setEvent_id(int event_id) {
		this.event_id = event_id;
	}

	public String getStud_email() {
		return stud_email;
	}

	public void setStud_email(String stud_email) {
		this.stud_email = stud_email;
	}

	public EventsModel getEvent() {
		return event;
	}

	public void setEvent(EventsModel event) {
		this.event = event;
	}

	public SavedEventsModel(int id, int event_id, String stud_email, EventsModel event) {
		super();
		this.id = id;
		this.event_id = event_id;
		this.stud_email = stud_email;
		this.event = event;
	}

	public SavedEventsModel() {
		super();
		// TODO Auto-generated constructor stub
	}

	@Override
	public String toString() {
		return "SavedEventsModel [id=" + id + ", event_id=" + event_id + ", stud_email=" + stud_email + ", event="
				+ event + "]";
	}
	
	
}
