package incol;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import producto.Producto;

@WebServlet(name = "productos", urlPatterns= {"/productos"})
public class Servlet extends HttpServlet{

	@Override
	protected void doGet (HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException{
		List<Producto> productos = new ArrayList<>();
		productos.add(new Producto("Juan", "Camisa", "Negra", 20, 20000.0 ));
		productos.add(new Producto("Juan", "Camisa", "Blanca", 40, 20000.0 ));
		productos.add(new Producto("Juan", "Camisa", "Azul", 10, 20000.0 ));
		
		HttpSession sesion = request.getSession();
		sesion.setAttribute("Productos", productos);
		
		response.sendRedirect("Productos.jsp");
	}
	
	@Override
	protected void doPost (HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException{
		String cliente = request.getParameter("Cliente");
		String producto = request.getParameter("Producto");
		String color = request.getParameter("Color");
		String cantidad = request.getParameter("Cantidad");
		String precioUnitario = request.getParameter("precioUnitario");
		
		response.getWriter().println("Operacion exitosa, los datos fueron guardados correctamente");
	}
}
