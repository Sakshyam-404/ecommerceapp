package ecommerceapp.dao;




import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import ecommerceapp.model.userInfo;

@Repository
public class userDao {
	@Autowired
	 private HibernateTemplate hibernateTemplate;
	
	@Transactional
	public int save(userInfo user) {
		int nofsave = (int)this.hibernateTemplate.save(user);
		return nofsave;
	}
	public userInfo getUser(String email) {
		return (userInfo)this.hibernateTemplate.execute(session->
		session.createQuery("FROM userInfo u WHERE u.email = :uemail", userInfo.class)
		.setParameter("uemail", email)
		.uniqueResult());
		
	}
	

}
