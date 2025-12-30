package ecommerceapp.model;

import java.util.List;

import javax.persistence.CascadeType;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.OneToMany;

@Entity
public class userInfo {
	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	private int id;
	private String name;
	private String email;
	private String password;
	
	@OneToMany (mappedBy = "userInfo", cascade = CascadeType.ALL, fetch = FetchType.EAGER)
	private List<Orderinfo> orderinfo;
	
	
	
	public int getId() {
		return id;
	}

	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	
	public void setOrderinfo(List<Orderinfo> orderinfo) {
		this.orderinfo = orderinfo;
	}

	
	public List<Orderinfo> getOrderinfo() {
		return orderinfo;
	}
	@Override
	public String toString() {
		return "userInfo [id=" + id + ", name=" + name + ", email=" + email + ", password=" + password + ", orderinfo="
				+ orderinfo + "]";
	}
	

}
