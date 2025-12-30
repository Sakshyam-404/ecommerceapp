package ecommerceapp.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import ecommerceapp.model.Orderinfo;
import ecommerceapp.model.userInfo;
import ecommerceapp.serviceLayer.orderService;
import jakarta.servlet.http.HttpSession;

@Controller
public class orderController {
	
	@Autowired
	private orderService orderService;
	
	
	@RequestMapping("/order")
	public String orderPlaced(HttpSession session,Model model) {
		userInfo attribute = (userInfo)session.getAttribute("userInfo");
		List<Orderinfo> orders = this.orderService.getOrders(attribute);
		System.out.println("this is running 123");
		model.addAttribute("order", orders);
		
		return "orderinfo";
		
	}
	
	
	@RequestMapping("/order/{id}")
	public String orderInfo(@PathVariable("id") int id, HttpSession session, Model model) {
		userInfo userInfo = (userInfo)session.getAttribute("userInfo");
		Orderinfo saveorder = this.orderService.saveorder(id,userInfo);
		model.addAttribute("order", saveorder);
		model.addAttribute("orderitems",saveorder.getOrderitems());
		return "order";
		
	}

}
