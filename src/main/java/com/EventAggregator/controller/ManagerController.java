package com.EventAggregator.controller;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

import javax.servlet.http.HttpServletRequest;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.EventAggregator.dao.EventManagerDao;
import com.EventAggregator.dao.EventsDao;
import com.EventAggregator.dao.StudentDao;
import com.EventAggregator.model.EventManagerModel;
import com.EventAggregator.model.EventsModel;
import com.EventAggregator.model.StudentModel;

@Controller
@RequestMapping("/manager")
public class ManagerController {
	ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
	
	EventManagerModel eventManager = context.getBean("eventManagerModel", EventManagerModel.class);
	EventManagerDao eventManagerDao = context.getBean("eventManagerDao", EventManagerDao.class);

	StudentModel student = context.getBean("studentModel", StudentModel.class);
	StudentDao studentDao = context.getBean("studentDao", StudentDao.class);
	
	EventsModel events = context.getBean("eventsModel", EventsModel.class);
	EventsDao eventsDao = context.getBean("eventsDao", EventsDao.class);
	


	@RequestMapping(value = "/register", method = RequestMethod.POST)
	public String registerEventManager(HttpServletRequest request) {

		String manager_name = request.getParameter("fullname");
		String manager_email = request.getParameter("email");
		String manager_password = request.getParameter("password");
		System.out.println("Registering Event Manager with email (STEP 2): " + manager_email);

		// Event Manager Agent Registration
		
		eventManager.setManager_email(manager_email);
		eventManager.setManager_name(manager_name);
		eventManager.setManager_password(manager_password);
		eventManager.setManager_status("PENDING");

		boolean result = eventManagerDao.addEventManager(eventManager);
		if (result) {
			System.out.println("Event Manager registered successfully.");
			return "index"; // redirect to login page
		} else {
			System.out.println("Event Manager registration failed.");
			return "index";
		}
	}
	
	@RequestMapping(path = "/login", method = RequestMethod.POST)
	public String managerLogin(HttpServletRequest request) {
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		EventManagerModel manager = eventManagerDao.getOneEventManager(email);
		if (manager != null && manager.getManager_password().equals(password) && manager.getManager_status().equals("APPROVED")) {
			
			request.getSession().setAttribute("managerEmail", manager.getManager_email());
	        request.getSession().setAttribute("managerName", manager.getManager_name());
	        
//	        Use these lines if you want to use session anywhere
//	        String managerEmail = (String) request.getSession().getAttribute("managerEmail");
//	        String managerName = (String) request.getSession().getAttribute("managerName");
	        
		    eventManager = manager;
			System.out.println("Event manager login successful.");
			return "redirect:/manager/dashboard";
		} else {
			System.out.println("Login failed for: " + email);
			return "redirect:/?error=login_failed";
		}
	}

	// Logout Maping
	@RequestMapping("/logout")
	public String managerLogout() {
		return "redirect:/";
	}

	@GetMapping("/dashboard")
	public String managerDashboard() {
		return "event-manager-dashboard";
	}


	@RequestMapping("/addEvent")
	public String addEventPage() {
		return "add-event";
	}
	
	@RequestMapping(path = "/submitAddEvent", method = RequestMethod.POST)
	public String submitAddEvents(HttpServletRequest request) {
	    
	    events.setType(request.getParameter("eventType"));
	    events.setTitle(request.getParameter("eventTitle"));
	    events.setDescription(request.getParameter("eventDescription"));
	    events.setSource(request.getParameter("organizer"));
	    events.setLocation(request.getParameter("locationType"));
	    events.setStartDate(request.getParameter("startDate"));
	    events.setEndDate(request.getParameter("endDate"));
	    events.setRegDeadline(request.getParameter("registrationDeadline"));
	    events.setDomanin(request.getParameter("domain"));
	    
//	    String managerEmail = eventManager.getManager_email();
//	    events.setManager_email(managerEmail);
	   
	    // Get manager email from session
	    String managerEmail = (String) request.getSession().getAttribute("managerEmail");
	    
	    // Check if manager is logged in
	    if (managerEmail == null) {
	        return "redirect:/?error=not_logged_in";
	    }
	    
	    events.setManager_email(managerEmail);
	    
	    int result = eventsDao.addEvents(events);
	    
	    if (result > 0) {
	        return "redirect:/manager/viewEvents";
	        //endpoint
	    } else {
	        request.setAttribute("errorMessage", "Failed to add event. Please try again.");
	        return "redirect:/manager/addEvent";
	    }
	}
	
	@RequestMapping("/viewEvents")
	public String viewEvents(Model m, HttpServletRequest request) {	
	    String managerEmail = (String) request.getSession().getAttribute("managerEmail");
	    if (managerEmail == null) {
	        return "redirect:/?error=not_logged_in";
	    }
	    
	    List<EventsModel> allEvents = eventsDao.getAllEvents();
	    List<EventsModel> managerEvents = new ArrayList<EventsModel>();
	    for (EventsModel event : allEvents) {
	        if (managerEmail.equals(event.getManager_email())) {
	            managerEvents.add(event);
	        }
	    }
	    m.addAttribute("allEvents", managerEvents);
	    return "view-posted-events";
	}
	
	@GetMapping("/eventDetails/{eventId}")
	public String eventDetailsPage(@PathVariable("eventId") int eventId, HttpServletRequest request, Model model) {
	    String managerEmail = (String) request.getSession().getAttribute("managerEmail");
	    if (managerEmail == null) {
	        return "redirect:/?error=not_logged_in";
	    }
	    
	    EventsModel event = eventsDao.getOneEvents(eventId);
	    
	    if (event != null && managerEmail.equals(event.getManager_email())) {
	        model.addAttribute("event", event);
	        return "event-details";
	    } else {
	        return "redirect:/manager/viewEvents?error=unauthorized";
	    }
	}
	
	@RequestMapping(path = "/deleteEvent", method = RequestMethod.POST)
	public String deleteEvent(HttpServletRequest request) {
	    String managerEmail = (String) request.getSession().getAttribute("managerEmail");
	    if (managerEmail == null) {
	        return "redirect:/?error=not_logged_in";
	    }
	    
	    int eventId = Integer.parseInt(request.getParameter("eventId"));
	    
	    try {
	        EventsModel event = eventsDao.getOneEvents(eventId);
	        if (event != null && managerEmail.equals(event.getManager_email())) {
	            eventsDao.deleteEvents(eventId);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	        return "redirect:/manager/viewEvents?error=delete_failed";
	    }
	    
	    return "redirect:/manager/viewEvents";
	}
	
	
	@GetMapping("/updateEventPage")
	public String updateEventPage(@RequestParam("eventId") int eventId, Model model, HttpServletRequest request) {
	    String managerEmail = (String) request.getSession().getAttribute("managerEmail");
	    if (managerEmail == null) {
	        return "redirect:/?error=not_logged_in";
	    }

	    EventsModel event = eventsDao.getOneEvents(eventId);
	    if (event != null && managerEmail.equals(event.getManager_email())) {
	        model.addAttribute("event", event);
	        return "update-event";  // name of your JSP file
	    } else {
	        return "redirect:/manager/viewEvents?error=unauthorized";
	    }
	}

	@RequestMapping(path = "/updateEvent", method = RequestMethod.POST)
	public String updateEvent(HttpServletRequest request) {

	    String managerEmail = (String) request.getSession().getAttribute("managerEmail");
	    if (managerEmail == null) {
	        return "redirect:/?error=not_logged_in";
	    }

	    int eventId = Integer.parseInt(request.getParameter("eventId"));

	    EventsModel event = eventsDao.getOneEvents(eventId);
	    if (event == null) {
	        return "redirect:/manager/viewEvents?error=not_found";
	    }

	    event.setType(request.getParameter("eventType"));
	    event.setTitle(request.getParameter("eventTitle"));
	    event.setDescription(request.getParameter("eventDescription"));
	    event.setSource(request.getParameter("organizer"));
	    event.setLocation(request.getParameter("locationType"));
	    event.setStartDate(request.getParameter("startDate"));
	    event.setEndDate(request.getParameter("endDate"));
	    event.setRegDeadline(request.getParameter("registrationDeadline"));
	    event.setDomanin(request.getParameter("domain"));

	    boolean updated = eventsDao.updateEvents(event);

	    if (updated) {
	        return "redirect:/manager/eventDetails/" + eventId + "?success=updated";
	    } else {
	        return "redirect:/manager/updateEventPage?eventId=" + eventId + "&error=update_failed";
	    }
	}

	
	
}
