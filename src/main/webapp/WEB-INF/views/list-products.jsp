<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Products</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 30px; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ddd; padding: 10px; text-align: left; }
        th { background-color: #f4f4f4; }
        .top-bar { margin-bottom: 15px; }
        a.button {
            display: inline-block;
            padding: 8px 12px;
            background: #1a73e8;
            color: #fff;
            text-decoration: none;
            border-radius: 4px;
            margin-right: 8px;
        }
        a.logout {
            display: inline-block;
            padding: 8px 12px;
            background: #555;
            color: #fff;
            text-decoration: none;
            border-radius: 4px;
        }
        a.action { margin-right: 8px; }
    </style>
</head>
<body>
<h2>Product Management</h2>
<div class="top-bar">
    <a class="button" href="products?action=new">Submit New Product</a>
    <a class="logout" href="auth?action=logout">Logout</a>
</div>

<table>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Description</th>
        <th>Price</th>
        <th>Stock</th>
        <th>Actions</th>
    </tr>
    <c:forEach var="product" items="${listProducts}">
        <tr>
            <td>${product.id}</td>
            <td>${product.name}</td>
            <td>${product.description}</td>
            <td>${product.price}</td>
            <td>${product.stock}</td>
            <td>
                <a class="action" href="products?action=edit&id=${product.id}">Update</a>
                <a class="action" href="products?action=delete&id=${product.id}"
                   onclick="return confirm('Delete this product?');">Delete</a>
            </td>
        </tr>
    </c:forEach>
</table>
</body>
</html>
