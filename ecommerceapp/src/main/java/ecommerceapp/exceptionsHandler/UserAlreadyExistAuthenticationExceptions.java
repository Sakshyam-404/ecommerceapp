package ecommerceapp.exceptionsHandler;

public class UserAlreadyExistAuthenticationExceptions extends RuntimeException {
	public UserAlreadyExistAuthenticationExceptions(String message) {
		super(message);
	}

}
