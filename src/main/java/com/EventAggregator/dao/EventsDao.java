package com.EventAggregator.dao;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.EventAggregator.model.EventsModel;


@Component
public class EventsDao {
	@Autowired
	private HibernateTemplate hibernateTemplate;

	@Transactional
	public int addEvents(EventsModel events){
		int result = (Integer) this.hibernateTemplate.save(events);
		return result;
	}
	
	public List<EventsModel> getAllEvents(){
		List<EventsModel> events = this.hibernateTemplate.loadAll(EventsModel.class);
		return events;
	}
	
	public EventsModel getOneEvents(int event_id){
		EventsModel events = this.hibernateTemplate.get(EventsModel.class, event_id);
		return events;
	}
	
	@Transactional
	public void deleteEvents(int event_id){
		EventsModel events = this.hibernateTemplate.get(EventsModel.class,event_id);
		this.hibernateTemplate.delete(events);
	}
	
	@Transactional
	public boolean updateEvents(EventsModel events){
		this.hibernateTemplate.update(events);
		return true;
	}
	
	public HibernateTemplate getHibernateTemplate() {
		return hibernateTemplate;
	}

	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}
	
}
