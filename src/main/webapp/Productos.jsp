<%@page import="java.util.List"%>
<%@page import="producto.Producto"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>INCOLNOVA - Mis Productos</title>
    <link rel="stylesheet" href="style-list.css">
</head>
<body>

    <div class="container">
        <header class="header">
            <h1>Mi Lista de Productos</h1>
            <a href="index.jsp" class="btn-back">← Volver al Formulario</a>
        </header>

        <div class="table-responsive">
            <table>
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Cliente</th>
                        <th>Producto</th>
                        <th>Color</th>
                        <th>Cant.</th>
                        <th>Precio Unit.</th>
                        <th>Total</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<Producto> listaProductos = (List) request.getSession().getAttribute("Productos");
                        int contador = 1;
                        if (listaProductos != null) {
                            for(Producto producto : listaProductos) {
                                double precioTotal = producto.getCantidad() * producto.getPrecioUnitario();
                    %>
                    <tr>
                        <td class="text-center"><strong><%= contador++ %></strong></td>
                        <td><%= producto.getCliente() %></td>
                        <td><%= producto.getProducto() %></td>
                        <td><span class="badge"><%= producto.getColor() %></span></td>
                        <td class="text-center"><%= producto.getCantidad() %></td>
                        <td class="text-right">$<%= String.format("%.2f", producto.getPrecioUnitario()) %></td>
                        <td class="text-right highlight">$<%= String.format("%.2f", precioTotal) %></td>
                    </tr>
                    <% 
                            } 
                        } else { 
                    %>
                    <tr>
                        <td colspan="7" class="text-center">No hay productos registrados.</td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>

</body>
</html>