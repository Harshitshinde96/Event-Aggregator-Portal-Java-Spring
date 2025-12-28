package com.EventAggregator.dao;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.EventAggregator.model.SavedEventsModel;

@Component
public class SavedEventsDao {
	@Autowired
	private HibernateTemplate hibernateTemplate;

	@Transactional
	public int addSavedEvents(SavedEventsModel savedEvents) {
		int r = (Integer) this.hibernateTemplate.save(savedEvents);
		return r;
	}

	public List<SavedEventsModel> getAllSavedEvents() {
		List<SavedEventsModel> savedEvents = this.hibernateTemplate.loadAll(SavedEventsModel.class);
		return savedEvents;
	}

	public SavedEventsModel getOneSavedEvents(int id) {
		SavedEventsModel savedEvents = this.hibernateTemplate.get(SavedEventsModel.class, id);
		return savedEvents;
	}

	@Transactional
	public void deleteSavedEvents(int id) {
		SavedEventsModel savedEvents = this.hibernateTemplate.get(SavedEventsModel.class, id);
		this.hibernateTemplate.delete(savedEvents);
	}

	@Transactional
	public void updateSavedEvents(SavedEventsModel savedEvents) {
		this.hibernateTemplate.update(savedEvents);
	}

	public HibernateTemplate getHibernateTemplate() {
		return hibernateTemplate;
	}

	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}

}
