<%@page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>INCOLNOVA S.A.S - Gestión</title>
    <link rel="stylesheet" href="Style.css">
</head>
<body>

    <div class="main-container">
        <section class="card">
            <header class="card-header">
                <h1>Guardar Producto</h1>
                <p>Ingrese los detalles del nuevo producto para el inventario.</p>
            </header>
            
            <form action="productos" method="POST" class="styled-form">
                <div class="form-group">
                    <label for="cliente">Cliente</label>
                    <input type="text" id="cliente" name="Cliente" placeholder="Nombre del cliente" required>
                </div>

                <div class="form-group">
                    <label for="producto">Producto</label>
                    <input type="text" id="producto" name="Producto" placeholder="Nombre del artículo" required>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="color">Color</label>
                        <input type="text" id="color" name="Color" placeholder="Ej: Azul">
                    </div>
                    <div class="form-group">
                        <label for="cantidad">Cantidad</label>
                        <input type="number" id="cantidad" name="Cantidad" min="1" required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="precio">Precio Unitario</label>
                    <div class="input-icon">
                        <span>$</span>
                        <input type="text" id="precio" name="precioUnitario" placeholder="0.00">
                    </div>
                </div>

                <button type="submit" class="btn-primary">Registrar Producto</button>
            </form>
        </section>

        <section class="card secondary-card">
            <h2>Lista de Productos</h2>
            <p>Acceda al catálogo completo de productos registrados.</p>
            <form action="productos" method="GET">
                <button type="submit" class="btn-secondary">Ver mis productos</button>
            </form>
        </section>
    </div>

</body>
</html>