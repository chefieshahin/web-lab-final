# JSP + JDBC Product CRUD (Very Simple E-commerce Demo)

Very simple product management app using:
- JSP (view)
- Servlet (controller)
- JDBC (database access)
- MySQL (database)

Features:
- Login
- Logout
- Submit product
- Product list
- Update product
- Delete product

## Project Structure

- `src/main/java/com/ecommerce/model/Product.java`
- `src/main/java/com/ecommerce/util/DBConnection.java`
- `src/main/java/com/ecommerce/dao/ProductDAO.java`
- `src/main/java/com/ecommerce/servlet/ProductServlet.java`
- `src/main/java/com/ecommerce/servlet/AuthServlet.java`
- `src/main/webapp/WEB-INF/views/login.jsp`
- `src/main/webapp/WEB-INF/views/list-products.jsp`
- `src/main/webapp/WEB-INF/views/product-form.jsp`
- `db/schema.sql`

## Database Setup

1. Create DB and table using:

```sql
source db/schema.sql;
```

Or copy/paste SQL from `db/schema.sql` in MySQL client.

## Update DB Credentials

Edit `src/main/java/com/ecommerce/util/DBConnection.java`:

- URL: `jdbc:mysql://localhost:3306/ecommerce_db?useSSL=false&serverTimezone=UTC`
- USER: `root`
- PASSWORD: `root`

Change these values to match your MySQL setup.

## Build

```bash
mvn clean package
```

WAR file output:
- `target/product-crud-jsp-jdbc.war`

## Deploy

1. Copy WAR to Tomcat `webapps/`
2. Start Tomcat
3. Open:

```text
http://localhost:8080/product-crud-jsp-jdbc/
```

## Login

- URL: `/auth?action=login`
- Demo username: `admin`
- Demo password: `admin123`

## Routes

- Login: `/auth?action=login`
- Logout: `/auth?action=logout`
- Product list: `/products`
- Submit form: `/products?action=new`
- Insert (submit): `/products?action=insert`
- Update form: `/products?action=edit&id=1`
- Update: `/products?action=update`
- Delete: `/products?action=delete&id=1`
