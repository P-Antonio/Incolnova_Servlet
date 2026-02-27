package producto;

public class Producto {

	private String cliente;
	private String producto;
	private String color;
	private int cantidad;
	private double precioUnitario;
	private double precioTotal;
	
	
	public Producto(String cliente, String producto, String color, int cantidad, double precioUnitario,
			double precioTotal) {
		super();
		this.cliente = cliente;
		this.producto = producto;
		this.color = color;
		this.cantidad = cantidad;
		this.precioUnitario = precioUnitario;
		this.precioTotal = precioTotal;
	}

	public Producto(String cliente, String producto, String color, int cantidad, double precioUnitario) {
		super();
		this.cliente = cliente;
		this.producto = producto;
		this.color = color;
		this.cantidad = cantidad;
		this.precioUnitario = precioUnitario;
	}

	public String getCliente() {
		return cliente;
	}


	public void setCliente(String cliente) {
		this.cliente = cliente;
	}


	public String getProducto() {
		return producto;
	}


	public void setProducto(String producto) {
		this.producto = producto;
	}


	public String getColor() {
		return color;
	}


	public void setColor(String color) {
		this.color = color;
	}


	public int getCantidad() {
		return cantidad;
	}


	public void setCantidad(int cantidad) {
		this.cantidad = cantidad;
	}


	public double getPrecioUnitario() {
		return precioUnitario;
	}


	public void setPrecioUnitario(double precioUnitario) {
		this.precioUnitario = precioUnitario;
	}


	public double getPrecioTotal() {
		return precioTotal;
	}


	public void setPrecioTotal(double precioTotal) {
		this.precioTotal = precioTotal;
	}
	
	
}
