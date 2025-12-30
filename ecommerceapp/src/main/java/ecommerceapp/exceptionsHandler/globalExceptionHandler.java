package ecommerceapp.exceptionsHandler;

import javax.security.auth.login.FailedLoginException;

import org.springframework.security.authentication.AuthenticationCredentialsNotFoundException;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

@ControllerAdvice
public class globalExceptionHandler {
	@ExceptionHandler(value=userCRUDExceptionHandler.class)
	public String userCRUDexception(userCRUDExceptionHandler ex,Model model) {
		System.out.println("Failed to save the user");
		model.addAttribute("error", "Failed to save the user");
		return "register";
		
		
	}
	
	@ExceptionHandler(value = IllegalArgumentException.class)
	public String registerValidator(IllegalArgumentException ex, Model model) {
		System.out.println(ex.getMessage());
		model.addAttribute("error", ex.getMessage());
		return "register";
		
	}
	
@ExceptionHandler(value = UsernameNotFoundException.class)	
public String userNameValidator(UsernameNotFoundException ex, Model model) {
	model.addAttribute("error", "user donot exist");
	return "login";
	
}
@ExceptionHandler(value = AuthenticationCredentialsNotFoundException.class)	
public String passwordValidator(AuthenticationCredentialsNotFoundException ex, Model model) {
	model.addAttribute("error", ex.getMessage());
	return "login";
	
}
@ExceptionHandler(value = UserAlreadyExistAuthenticationExceptions.class)
public String userAlreadyExits(UserAlreadyExistAuthenticationExceptions ex, Model model) {
	model.addAttribute("error", ex.getMessage());
	return "register";
	
}

}
