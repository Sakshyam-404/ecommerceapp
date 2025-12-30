package ecommerceapp.serviceLayer;

import java.security.PublicKey;
import java.time.LocalDateTime;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import ecommerceapp.dao.OrderDao;
import ecommerceapp.dao.productDao;
import ecommerceapp.model.Orderinfo;
import ecommerceapp.model.Orderitems;
import ecommerceapp.model.userInfo;

@Service
public class orderService {
	
	@Autowired
	private OrderDao orderDao;
	
	@Autowired
	private productDao productDao;

	public Orderinfo saveorder(int id, userInfo userInfo) {
		Orderinfo order= new Orderinfo();
		order.setUserInfo(userInfo);
		order.setTimestampDateTime(LocalDateTime.now());
		Orderitems orderitems= new Orderitems();
		orderitems.setProductinfos(productDao.getProductinfo(id));
		orderitems.setOrderinfo(order);
		order.setOrderitems(List.of(orderitems));
		orderDao.saveOrder(order);
		System.out.println("success");
		return order;
		
	}
	
	public List<Orderinfo> getOrders(userInfo user) {
		List<Orderinfo> order = this.orderDao.getOrder(user.getId());
		return order;
		
	}
	
	

}
