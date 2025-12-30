package ecommerceapp.entities;

public class ProductDto {
	private String name;
	private String shortDeString;
	private String description;
	private Long price;
	private String imgname;
	
	
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public Long getPrice() {
		return price;
	}
	public void setPrice(Long price) {
		this.price = price;
	}
	
	
	public String getImgname() {
		return imgname;
	}
	public void setImgname(String imgname) {
		this.imgname = imgname;
	}
	
	public String getShortDeString() {
		return shortDeString;
	}
	public void setShortDeString(String shortDeString) {
		this.shortDeString = shortDeString;
	}
	@Override
	public String toString() {
		return "ProductDto [name=" + name + ", description=" + description + ", price=" + price + "]";
	}
	

}
