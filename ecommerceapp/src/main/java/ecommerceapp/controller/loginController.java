package ecommerceapp.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import ecommerceapp.entities.UserinfoDto;
import ecommerceapp.model.userInfo;
import ecommerceapp.serviceLayer.serviceLayer;
import jakarta.servlet.http.HttpSession;

@Controller
public class loginController {
	@Autowired
	private serviceLayer service;
	@RequestMapping("/")
	public String start() {
		return "index";
	}
	
	@RequestMapping("/login")
	public String home() {
		return "login";
	}
	@RequestMapping("/register")
	public String registerPage() {
		return "register";
	}
	
	@RequestMapping(path="/registerData", method = RequestMethod.POST)
	public String registerData(@ModelAttribute UserinfoDto userinfoDto) {
		this.service.registerUser(userinfoDto);
		return "redirect:login";
		
		
	}
	
	@RequestMapping(path = "/loginData", method = RequestMethod.POST)
	public String loginValidator(@RequestParam("email") String email, @RequestParam("password") String password, HttpSession session) {
		
		userInfo userInfo = this.service.validateUser(email, password);
		if(userInfo==null) {
			System.out.println("user null");
			return"redirect:login";
			
		}
		
		session.setAttribute("userInfo", userInfo);
			return "redirect:dashboard";

}
	
	@RequestMapping("/logout")
	public String logout(HttpSession session) {
		session.invalidate();
		return "redirect:login";
	
	}
	

}