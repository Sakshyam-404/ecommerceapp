package ecommerceapp.model;



import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;


@Entity
public class Orderitems 
{
	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	private int item_id;
	@ManyToOne
	@JoinColumn(name="order_id")
	private Orderinfo orderinfo;
	
	@ManyToOne
	@JoinColumn(name="product_id")
	private Productinfo productinfos;

	public Orderinfo getOrderinfo() {
		return orderinfo;
	}



	public void setOrderinfo(Orderinfo orderinfo) {
		this.orderinfo = orderinfo;
	}


	public Productinfo getProductinfos() {
		return productinfos;
	}



	public void setProductinfos(Productinfo productinfos) {
		this.productinfos = productinfos;
	}



	@Override
	public String toString() {
		return "Orderitems [orderinfo=" + orderinfo + ", productinfos=" + productinfos + "]";
	}
	
	
	
	
	

}
