package com.EventAggregator.dao;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.EventAggregator.model.StudentModel;

@Component
public class StudentDao {
	@Autowired
	private HibernateTemplate hibernateTemplate;
	
	@Transactional
	public boolean addStudent(StudentModel student){
		Object result = this.hibernateTemplate.save(student);
		return result != null;
	}
	
	public List<StudentModel> getAllStudent(){
		List<StudentModel> student = this.hibernateTemplate.loadAll(StudentModel.class);
		return student;
	}
	
	public StudentModel getOneStudent(String email){
		StudentModel student = this.hibernateTemplate.get(StudentModel.class, email);
		return student;
	}
	
	@Transactional
	public void deleteStudent(String email){
		StudentModel student = this.hibernateTemplate.get(StudentModel.class,email);
		this.hibernateTemplate.delete(student);
	}
	
	@Transactional
	public void updateStudent(StudentModel student){
		this.hibernateTemplate.update(student);
	}
	
	public HibernateTemplate getHibernateTemplate() {
		return hibernateTemplate;
	}

	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}
	
}
