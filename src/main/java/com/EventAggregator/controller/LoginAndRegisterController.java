package com.EventAggregator.controller;

import javax.servlet.http.HttpServletRequest;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import com.EventAggregator.dao.EventManagerDao;
import com.EventAggregator.dao.StudentDao;
import com.EventAggregator.model.EventManagerModel;
import com.EventAggregator.model.StudentModel;

@Controller
public class LoginAndRegisterController {
	ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
	
	EventManagerModel eventManager = context.getBean("eventManagerModel", EventManagerModel.class);
	EventManagerDao eventManagerDao = context.getBean("eventManagerDao", EventManagerDao.class);

	StudentModel student = context.getBean("studentModel", StudentModel.class);
	StudentDao studentDao = context.getBean("studentDao", StudentDao.class);
	
	@RequestMapping("/")
	public String openLoginPage() {
		return "index";
	}

	 @GetMapping("/test")
	    @ResponseBody
	    public String test() {
	        return "Application is running!";
	    }
	
	@PostMapping("/loginUser")
	    public String handleLogin(HttpServletRequest request) {
			String email = request.getParameter("email");
			String password = request.getParameter("password");
			String role = request.getParameter("role");
	        if (role.equalsIgnoreCase("admin")) {
	            return "forward:/admin/login";
	        } else if (role.equalsIgnoreCase("eventManager")) {
	            return "forward:/manager/login";
	        } else if (role.equalsIgnoreCase("student")) {
	            return "forward:/student/login";
	        }
	        return "index";
	    }

		@RequestMapping(value = "/registerUser", method = RequestMethod.POST)
		public String registerUser(HttpServletRequest request) {
			String fullname = request.getParameter("fullname");
			String email = request.getParameter("email");
			String password = request.getParameter("password");
			String role = request.getParameter("role");
			System.out.println("Registering user with email (STEP 1): " + email);
			
			 if (role.equalsIgnoreCase("eventManager")) {
				 return "forward:/manager/register";
		     } else if (role.equalsIgnoreCase("student")) {
		            return "forward:/student/register";
		     } else{
		        	return "index";
		      }
		}
		
		
		
}

