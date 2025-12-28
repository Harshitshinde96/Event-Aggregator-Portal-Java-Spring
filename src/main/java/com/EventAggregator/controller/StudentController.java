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
import com.EventAggregator.dao.SavedEventsDao;
import com.EventAggregator.dao.StudentDao;
import com.EventAggregator.model.EventManagerModel;
import com.EventAggregator.model.EventsModel;
import com.EventAggregator.model.SavedEventsModel;
import com.EventAggregator.model.StudentModel;

@Controller
@RequestMapping("/student")
public class StudentController {
ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
	
	EventManagerModel eventManager = context.getBean("eventManagerModel", EventManagerModel.class);
	EventManagerDao eventManagerDao = context.getBean("eventManagerDao", EventManagerDao.class);

	StudentModel student = context.getBean("studentModel", StudentModel.class);
	StudentDao studentDao = context.getBean("studentDao", StudentDao.class);
	
	EventsModel events = context.getBean("eventsModel", EventsModel.class);
	EventsDao eventsDao = context.getBean("eventsDao", EventsDao.class);
	
	SavedEventsModel savedEvents = context.getBean("savedEventsModel", SavedEventsModel.class);
	SavedEventsDao savedEventsDao = context.getBean("savedEventsDao", SavedEventsDao.class);
	
	@RequestMapping(value = "/register", method = RequestMethod.POST)
	public String registerStudent(HttpServletRequest request) {

		String stud_name = request.getParameter("fullname");
		String stud_email = request.getParameter("email");
		String stud_password = request.getParameter("password");
		System.out.println("Registering Student with email (STEP 2): " + stud_email);

		// Event Manager Agent Registration
		
		student.setStud_email(stud_email);
		student.setStud_name(stud_name);
		student.setStud_password(stud_password);
		student.setStud_status("UNBLOCKED");


		boolean result = studentDao.addStudent(student);
		if (result) {
			System.out.println("Student registered successfully.");
			return "index"; // redirect to login page
		} else {
			System.out.println("Student registration failed.");
			return "index";
		}
	}
	
	@RequestMapping(path = "/login", method = RequestMethod.POST)
	public String agentLogin(HttpServletRequest request) {
		String email = request.getParameter("email");
		String password = request.getParameter("password");
	    student= studentDao.getOneStudent(email);
		if (student != null && student.getStud_password().equals(password) && student.getStud_status().equals("UNBLOCKED")) {
			
			request.getSession().setAttribute("studentEmail", student.getStud_email());
	        request.getSession().setAttribute("studentName", student.getStud_name());
	        
//	        Use these lines if you want to use session anywhere
//	        String managerEmail = (String) request.getSession().getAttribute("managerEmail");
//	        String managerName = (String) request.getSession().getAttribute("managerName");
	        
			System.out.println("Student login successful.");
			return "redirect:/student/dashboard";
		} else {
			System.out.println("Login failed for: " + email);
			return "redirect:/?error=login_failed";
		}
	}
	
	// Logout Maping
	@RequestMapping("/logout")
	public String studentLogout() {
		return "redirect:/";
	}

	@GetMapping("/dashboard")
	public String studentDashboard() {
		return "student-dashboard";
	}
	
	
	@RequestMapping("/viewAllEvents")
	public String viewAllEvents(Model m, HttpServletRequest request) {	
	    List<EventsModel> allEvents = eventsDao.getAllEvents();
	    m.addAttribute("allEvents", allEvents);
	    return "view-all-events-student";
	}
	
	//View Single Event
	@GetMapping("/viewEvent/{eventId}")
	public String eventDetailsPage(@PathVariable("eventId") int eventId, HttpServletRequest request, Model model) {
	    
	    EventsModel event = eventsDao.getOneEvents(eventId);
	    if (event != null ) {
	        model.addAttribute("event", event);
	        return "view-event-details-student";
	    } else {
	        return "redirect:/student/viewAllEvents?error=unauthorized";
	    }
	}
	
	@RequestMapping(path = "/saveEvent", method = RequestMethod.POST)
	public String saveEvent(HttpServletRequest request) {
	    String studentEmail = (String) request.getSession().getAttribute("studentEmail");
	    if (studentEmail == null) {
	        return "redirect:/?error=not_logged_in";
	    }
	    
	    int eventId = Integer.parseInt(request.getParameter("eventId"));
	    
	    try {
	        EventsModel event = eventsDao.getOneEvents(eventId);
	        if (event != null ) {
	        	savedEvents.setStud_email(studentEmail);
	        	savedEvents.setEvent_id(event.getEvent_id());
	           	savedEventsDao.addSavedEvents(savedEvents);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	        return "redirect:/student/viewAllEvents?error=delete_failed";
	    }
	    
	    return "redirect:/student/viewAllEvents";
	}
	


	//View Saved Events
	@RequestMapping("/viewSavedEvents")
	public String viewSavedEvents(Model m, HttpServletRequest request) {	
	    String studentEmail = (String) request.getSession().getAttribute("studentEmail");
	    if (studentEmail == null) {
	        return "redirect:/?error=not_logged_in";
	    }
	    
	    List<SavedEventsModel> allSavedEvents = savedEventsDao.getAllSavedEvents();
	    List<SavedEventsModel> studentEvents = new ArrayList<SavedEventsModel>();
	    
	    for(SavedEventsModel savedEvent : allSavedEvents){
	        if(studentEmail.equals(savedEvent.getStud_email())){
	            // Get the full event details for each saved event
	            EventsModel event = eventsDao.getOneEvents(savedEvent.getEvent_id());
	            savedEvent.setEvent(event); // Set the event details
	            studentEvents.add(savedEvent);
	        }
	    }
	    m.addAttribute("studentEvents", studentEvents);
	    return "view-saved-events"; // Make sure this JSP file exists
	}

	// Add removeSavedEvent method using existing DAO methods
	@RequestMapping(path = "/removeSavedEvent", method = RequestMethod.POST)
	public String removeSavedEvent(HttpServletRequest request) {
	    String studentEmail = (String) request.getSession().getAttribute("studentEmail");
	    if (studentEmail == null) {
	        return "redirect:/?error=not_logged_in";
	    }
	    
	    int eventId = Integer.parseInt(request.getParameter("eventId"));
	    
	    try {
	        // Get all saved events
	        List<SavedEventsModel> allSavedEvents = savedEventsDao.getAllSavedEvents();
	        
	        // Find the specific saved event for this student and event
	        Integer savedEventId = null;
	        for (SavedEventsModel savedEvent : allSavedEvents) {
	            if (studentEmail.equals(savedEvent.getStud_email()) && eventId == savedEvent.getEvent_id()) {
	                savedEventId = savedEvent.getId();
	                break;
	            }
	        }
	        
	        if (savedEventId != null) {
	            // Use the existing deleteSavedEvents method
	            savedEventsDao.deleteSavedEvents(savedEventId);
	            return "redirect:/student/viewSavedEvents?success=event_removed";
	        } else {
	            return "redirect:/student/viewSavedEvents?error=event_not_found";
	        }
	        
	    } catch (Exception e) {
	        e.printStackTrace();
	        return "redirect:/student/viewSavedEvents?error=remove_failed";
	    }
	}

	
}
