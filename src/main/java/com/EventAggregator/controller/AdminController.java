package com.EventAggregator.controller;

import java.util.ArrayList;
import java.util.List;

import javax.servlet.http.HttpServletRequest;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.EventAggregator.dao.EventManagerDao;
import com.EventAggregator.dao.EventsDao;
import com.EventAggregator.dao.StudentDao;
import com.EventAggregator.model.EventManagerModel;
import com.EventAggregator.model.EventsModel;
import com.EventAggregator.model.StudentModel;


@Controller
@RequestMapping("/admin")
public class AdminController {
	ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
	
	EventManagerModel eventManager = context.getBean("eventManagerModel", EventManagerModel.class);
	EventManagerDao eventManagerDao = context.getBean("eventManagerDao", EventManagerDao.class);

	StudentModel student = context.getBean("studentModel", StudentModel.class);
	StudentDao studentDao = context.getBean("studentDao", StudentDao.class);
	
	EventsModel events = context.getBean("eventsModel", EventsModel.class);
	EventsDao eventsDao = context.getBean("eventsDao", EventsDao.class);
	
	

	@RequestMapping(path = "/login", method = RequestMethod.POST)
	public String adminLogin(HttpServletRequest request) {
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		if (email.equals("admin@gmail.com") && password.equals("admin")) {
			System.out.println("Admin login successful.");
			return "redirect:/admin/dashboard";
		} else {
			System.out.println("Admin login failed.");
			return "redirect:/";
		}
	}
	
	// Logout Maping
	@RequestMapping("/logout")
	public String adminlogout() {
		return "redirect:/";
	}
	
	@GetMapping("/dashboard")
	public String adminDashboard() {
		return "admin-dashboard";
	}
	
	//Manage Event Managers Maping
	@RequestMapping("/manageEventManagers")
	public String manageManagers(Model m) {
		List<EventManagerModel> allManagers = eventManagerDao.getAllEventManagers();
		m.addAttribute("allManagers", allManagers);
		return "manage-event-managers";
	}

	@RequestMapping(path = "/changeStatus", method = RequestMethod.POST)
	public String changeStatus(HttpServletRequest request) {
		String email = request.getParameter("manager_email");
		String newStatus = request.getParameter("newStatus");

		eventManager = eventManagerDao.getOneEventManager(email);
		if(eventManager != null){
			eventManager.setManager_status(newStatus);
			eventManagerDao.updateEventManager(eventManager);
		}
		
		return "redirect:/admin/manageEventManagers";
	}
	
	@RequestMapping(path = "/toggleBlock", method = RequestMethod.POST)
    public String toggleBlock(HttpServletRequest request) {
        String email = request.getParameter("manager_email");
        String action = request.getParameter("action");

        EventManagerModel manager = eventManagerDao.getOneEventManager(email);
        if(manager != null){
            if("block".equals(action)) {
                manager.setManager_status("BLOCKED");
            } else if("unblock".equals(action)) {
                manager.setManager_status("APPROVED");
            }
            eventManagerDao.updateEventManager(manager);
        }
        
        return "redirect:/admin/manageEventManagers";
    }
	
	
	//Manage Students Mapping
	
	@RequestMapping("/registeredStudents")
	public String viewAllStudents(Model m) {
		List<StudentModel> allStudents = studentDao.getAllStudent();
		m.addAttribute("allStudents", allStudents);
		return "registered-students";
	}

	
	@RequestMapping(path = "/toggleStudentBlock", method = RequestMethod.POST)
    public String toggleStudentBlock(HttpServletRequest request) {
        String email = request.getParameter("student_email");
        String action = request.getParameter("action");

        StudentModel student = studentDao.getOneStudent(email);
        if(student != null){
            if("block".equals(action)) {
                student.setStud_status("BLOCKED");
            } else if("unblock".equals(action)) {
                student.setStud_status("UNBLOCKED");
            }
            studentDao.updateStudent(student);
        }
        
        return "redirect:/admin/registeredStudents";
    }
	   
	@RequestMapping("/viewAllEvents")
	public String viewAllEvents(Model m, HttpServletRequest request) {	
	    List<EventsModel> allEvents = eventsDao.getAllEvents();
	    m.addAttribute("allEvents", allEvents);
	    return "view-all-events";
	}
	
	//View Single Event
	@GetMapping("/viewEvent/{eventId}")
	public String eventDetailsPage(@PathVariable("eventId") int eventId, HttpServletRequest request, Model model) {
	    
	    EventsModel event = eventsDao.getOneEvents(eventId);
	    if (event != null ) {
	        model.addAttribute("event", event);
	        return "view-single-event";
	    } else {
	        return "redirect:/admin/viewAllEvents?error=unauthorized";
	    }
	}
	
	   
}
