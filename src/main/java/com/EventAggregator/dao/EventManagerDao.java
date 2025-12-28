package com.EventAggregator.dao;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.EventAggregator.model.EventManagerModel;

@Component
public class EventManagerDao {
	@Autowired
	private HibernateTemplate hibernateTemplate;
	
	@Transactional
	public boolean addEventManager(EventManagerModel eventManager){
		Object result = this.hibernateTemplate.save(eventManager);
		return result != null;
	}
	
	public List<EventManagerModel> getAllEventManagers(){
		List<EventManagerModel> eventManager = this.hibernateTemplate.loadAll(EventManagerModel.class);
		return eventManager;
	}
	
	public EventManagerModel getOneEventManager(String email){
		EventManagerModel eventManager = this.hibernateTemplate.get(EventManagerModel.class, email);
		return eventManager;
	}
	
	@Transactional
	public void deleteEventManager(String email){
		EventManagerModel eventManager = this.hibernateTemplate.get(EventManagerModel.class,email);
		this.hibernateTemplate.delete(eventManager);
	}
	
	@Transactional
	public void updateEventManager(EventManagerModel eventManager){
		this.hibernateTemplate.update(eventManager);
	}

	public HibernateTemplate getHibernateTemplate() {
		return hibernateTemplate;
	}

	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}
		
}
