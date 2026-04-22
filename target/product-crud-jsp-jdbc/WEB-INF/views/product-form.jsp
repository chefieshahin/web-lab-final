<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Product Form</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 30px; }
        .container { max-width: 500px; }
        label { display: block; margin-top: 12px; font-weight: bold; }
        input, textarea {
            width: 100%;
            padding: 8px;
            margin-top: 6px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        button {
            margin-top: 16px;
            padding: 10px 14px;
            border: 0;
            background: #1a73e8;
            color: #fff;
            border-radius: 4px;
            cursor: pointer;
        }
        a { margin-left: 10px; }
    </style>
</head>
<body>
<div class="container">
    <h2>
        <c:if test="${product != null}">Update Product</c:if>
        <c:if test="${product == null}">Submit Product</c:if>
    </h2>

    <form action="products" method="post">
        <c:if test="${product != null}">
            <input type="hidden" name="action" value="update"/>
            <input type="hidden" name="id" value="${product.id}"/>
        </c:if>
        <c:if test="${product == null}">
            <input type="hidden" name="action" value="insert"/>
        </c:if>

        <label for="name">Name</label>
        <input id="name" name="name" type="text" value="${product.name}" required/>

        <label for="description">Description</label>
        <textarea id="description" name="description" rows="4" required>${product.description}</textarea>

        <label for="price">Price</label>
        <input id="price" name="price" type="number" step="0.01" min="0" value="${product.price}" required/>

        <label for="stock">Stock</label>
        <input id="stock" name="stock" type="number" min="0" value="${product.stock}" required/>

        <button type="submit">Save</button>
        <a href="products">Back to List</a>
        <a href="auth?action=logout">Logout</a>
    </form>
</div>
</body>
</html>
