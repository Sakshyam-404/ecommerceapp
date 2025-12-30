package ecommerceapp.dao;


import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import ecommerceapp.model.Orderinfo;



@Repository
public class OrderDao {
	
	
	@Autowired
	private HibernateTemplate hibernateTemplate;
	
	@Transactional
	public int saveOrder(Orderinfo Orderinfo) {
		
		int save = (int)this.hibernateTemplate.save(Orderinfo);
		return save;
	}
	
	
	@Transactional
	public List<Orderinfo> getOrder(int id) {
		
		List<Orderinfo> orders = (List<Orderinfo>) hibernateTemplate.execute(session -> 
	    session.createQuery("FROM Orderinfo o WHERE o.userInfo.id = :uid", Orderinfo.class)
	           .setParameter("uid", id)
	           .getResultList()
	);
		return orders;

		
		
	}
	


}
