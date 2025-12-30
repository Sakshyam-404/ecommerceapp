package ecommerceapp.dao;


import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import ecommerceapp.model.Productinfo;
@Repository
public class productDao {
	@Autowired
	private HibernateTemplate hibernateTemplate;
	
	@Transactional
	public int saveProduct(Productinfo productinfo) {
		int save =(int) this.hibernateTemplate.save(productinfo);
		return save;	
	}

	
	public List<Productinfo> getAllProductinfos(){
		List<Productinfo> all = this.hibernateTemplate.loadAll(Productinfo.class);
		return all;
	}
	
	public Productinfo getProductinfo(int id) {
		return (Productinfo)this.hibernateTemplate.execute(session->session
				.createQuery("From Productinfo p WHERE p.pid = :prod_id",Productinfo.class)
				.setParameter("prod_id",id).
				uniqueResult());
				
		
	}
}
