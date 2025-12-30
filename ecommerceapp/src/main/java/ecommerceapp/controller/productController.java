package ecommerceapp.controller;

import java.io.File;
import java.io.IOException;
import java.net.MalformedURLException;
import java.net.URI;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.io.Resource;
import org.springframework.core.io.UrlResource;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import ecommerceapp.entities.ProductDto;
import ecommerceapp.model.Productinfo;
import ecommerceapp.serviceLayer.serviceLayer;

@Controller
public class productController {
	
	@Autowired
	private serviceLayer service;
	@RequestMapping("/productadd")
	public String productAddForm() {
		return "productadd";
	}
	
	@RequestMapping(path="product-add", method = RequestMethod.POST)
	public String addProduct(@RequestParam("name") String name,
			@RequestParam("price") Long price,
			@RequestParam("shortDescription") String shortDesc,
			@RequestParam("description") String description,
		
			@RequestParam("image") MultipartFile file) {
		ProductDto productDto= new ProductDto();
		productDto.setName(name);
		productDto.setPrice(price);
		productDto.setDescription(description);
		productDto.setShortDeString(shortDesc);
		this.service.saveProduct(productDto,file);
		return "redirect:productadd";
	}

	
	@RequestMapping("/dashboard")
	public String dashboard(Model model) {
		List<Productinfo> allprodList = this.service.getAllprodList();
		model.addAttribute("allprodList",allprodList);
		return "dashboard";
	}
	
	@RequestMapping("/product/{imagename}")
	@ResponseBody
	public ResponseEntity<byte[]> getImage(@PathVariable("imagename") String imgname){
		Path path = Paths.get("C:\\ecommerce\\uploads").resolve(imgname);
		URI uri = path.toUri();
		try {
			byte[] imgBytes=Files.readAllBytes(path);
			return ResponseEntity.ok().contentType(MediaType.IMAGE_JPEG).body(imgBytes);
		}
		 catch (IOException e) {
			 return ResponseEntity.notFound().build();
		}
	}
	
	
	@RequestMapping("/dashboard/{id}")
	public String dashboard(@PathVariable("id") int id, Model model) {
		Productinfo productbyId = this.service.getProductbyId(id);
		model.addAttribute("product",productbyId);
		return "productinfo";
	}
	
	
	

}
