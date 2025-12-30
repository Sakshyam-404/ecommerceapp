package ecommerceapp.serviceLayer;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.security.authentication.AuthenticationCredentialsNotFoundException;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.security.crypto.bcrypt.BCrypt;
import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.multipart.MultipartFile;

import ecommerceapp.dao.productDao;
import ecommerceapp.dao.userDao;
import ecommerceapp.entities.ProductDto;
import ecommerceapp.entities.UserinfoDto;

import ecommerceapp.exceptionsHandler.UserAlreadyExistAuthenticationExceptions;
import ecommerceapp.exceptionsHandler.userCRUDExceptionHandler;
import ecommerceapp.model.Productinfo;
import ecommerceapp.model.userInfo;

@Service
public class serviceLayer {
	@Autowired
	private userDao userDao;
	
	@Autowired
	private productDao productDao;
	
	

	public int registerUser(UserinfoDto userinfoDto) {
		
		
		if(!(userinfoDto.getPassword().equals(userinfoDto.getConfirmPassword()))) {
			throw new IllegalArgumentException("password donot match");
			
			
		}
		else {
			System.out.println("Success");
			userInfo user = this.userDao.getUser(userinfoDto.getEmail());
			if(user==null) {
			userInfo userInfo = new userInfo();
			String hashedString = BCrypt.hashpw(userinfoDto.getPassword(),BCrypt.gensalt());
			userInfo.setName(userinfoDto.getName());
			userInfo.setEmail(userinfoDto.getEmail());
			
			userInfo.setPassword(hashedString);
			
			try {
			int save = this.userDao.save(userInfo);
			return save;
			}
			catch (DataIntegrityViolationException e)
			{
				throw new userCRUDExceptionHandler("Failed to save data", e);

			}
			}
			else {
				throw new UserAlreadyExistAuthenticationExceptions("User Already exits");
			}
			
		}
	}
	
	public userInfo validateUser(String email, String pass) {

		userInfo user = this.userDao.getUser(email);
		if(user==null) {
			throw new UsernameNotFoundException("User not found");
		}
		else {
			boolean checkpw = BCrypt.checkpw(pass, user.getPassword());
			System.out.println("This is running");
			if(!checkpw) {
				throw new AuthenticationCredentialsNotFoundException("Invalid username or password");
			}
			else {
				return user;
			}
		}
		
		
		
	}
	
	public int saveProduct(ProductDto productDto, MultipartFile file) {
		
		File uploaddirFile=new File("C:\\ecommerce\\uploads");

			if(!uploaddirFile.exists()) {
				uploaddirFile.mkdir();
			}
			String contentType=file.getContentType();
				if(!("image/jpeg".equals(contentType))
						||("image/png".equals(contentType))
						||("image/gif").equals(contentType)) {
					throw new IllegalStateException("Invalid File type");
					
				}
				else {
					String filename = Paths.get(file.getOriginalFilename()).getFileName().toString();
					File destFile=new File(uploaddirFile,filename);
					
					try {
						file.transferTo(destFile);
						
						
						Productinfo productinfo= new Productinfo();
						productinfo.setName(productDto.getName());
						productinfo.setDescription(productDto.getDescription());
						productinfo.setShortDeString(productDto.getShortDeString());
						productinfo.setPrice(productDto.getPrice());
						productinfo.setImagePath(filename);
						
						int saveProduct = this.productDao.saveProduct(productinfo);
						return saveProduct;
					} catch (IllegalStateException e) {
						
						throw new IllegalStateException("Invalid File type");
		
					} catch (IOException e) {
						

						System.out.println("Couldnt transfer the file");
						return 0;
						
					}
					
				}

		
	}
	
	
	public List<Productinfo> getAllprodList(){
		return this.productDao.getAllProductinfos();
	}
	
	
	public Productinfo getProductbyId(int id) {
		return this.productDao.getProductinfo(id);
	}
	
	
	
}
