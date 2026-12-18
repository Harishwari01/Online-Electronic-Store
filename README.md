# E-Commerce Management System

A Java web application for managing an online store. It provides separate workflows for administrators to manage products and customers to browse and purchase products.

## Features

- Admin login
- Add, edit, view, and delete products
- Customer registration and login
- Browse products as a customer
- Purchase products
- Update purchase information
- Session-based login and logout

## Technologies

- Java 8
- Java Servlets (javax.servlet)
- Apache Tomcat 9
- HTML, CSS, and JavaScript
- JDBC
- [Database name, such as Oracle or MySQL]

## Requirements

- JDK 8
- Eclipse IDE with Web Tools Platform (WTP)
- Apache Tomcat 9
- [Database server and JDBC driver]

## Run in Eclipse

1. Import the project into Eclipse as an existing project.
2. Configure the database connection in DBInfo.java and DBConnect.java.
3. Add the required JDBC driver to the project’s build path.
4. Configure Tomcat 9 in Eclipse.
5. Add **E-Commerce Management System** to the Tomcat server.
6. Start the server and open:

   http://localhost:8081/E-Commerce-Management-System/

   Change the port or context path in the URL if your Eclipse server uses different values.

## Database Setup

Create the database and tables required by the application, then update the connection URL, username, and password in the database configuration files.

> Add your SQL schema or setup instructions here.

## Project Structure

text
src/main/java/com/pack1/   Java servlets, beans, and DAO classes
src/main/webapp/           Web pages and application resources
src/main/webapp/WEB-INF/   Web application configuration
