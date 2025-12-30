package ecommerceapp.model;

import java.time.LocalDateTime;
import java.util.List;

import javax.persistence.CascadeType;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.OneToMany;


@Entity
public class Orderinfo {
	
	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	private int orderid;
	
	private LocalDateTime timestampDateTime;
	
	@ManyToOne
	@JoinColumn(name = "user_id")
	private  userInfo userInfo;
	
	@OneToMany(mappedBy = "orderinfo",cascade = CascadeType.ALL, fetch = FetchType.EAGER)
	private List<Orderitems> orderitems;
	
	
	public int getOrderid() {
		return orderid;
	}
	public LocalDateTime getTimestampDateTime() {
		return timestampDateTime;
	}
	public void setTimestampDateTime(LocalDateTime timestampDateTime) {
		this.timestampDateTime = timestampDateTime;
	}
	public userInfo getUserInfo() {
		return userInfo;
	}
	public List<Orderitems> getOrderitems() {
		return orderitems;
	}
	public void setOrderid(int orderid) {
		this.orderid = orderid;
	}
	public void setUserInfo(userInfo userInfo) {
		this.userInfo = userInfo;
	}
	public void setOrderitems(List<Orderitems> orderitems) {
		this.orderitems = orderitems;
	}
	@Override
	public String toString() {
		return "Orderinfo [orderid=" + orderid + ", timestampDateTime=" + timestampDateTime + ", userInfo=" + userInfo
				+ ", orderitems=" + orderitems + "]";
	}
	
	
	

}
