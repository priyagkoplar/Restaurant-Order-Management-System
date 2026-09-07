# 🍽️ Restaurant Order Management System

A web-based **Restaurant Order Management System** developed using **Java, JSP, Servlets, and MySQL** to simplify restaurant operations by providing separate workflows for customers and administrators.

The system allows customers to browse the menu, add items to a cart, place orders, and view their orders, while administrators can manage restaurant operations through a dedicated dashboard.

## 🚀 Features

### 👤 Customer Module

* Customer registration and login
* Browse restaurant menu
* View available food items
* Add items to cart
* Manage cart items
* Place food orders
* View order confirmation
* Track previous orders

### 🛠️ Admin Module

* Secure admin login
* Admin dashboard
* Manage restaurant menu
* View customer orders
* Manage order-related operations
* Centralized restaurant administration

## 🏗️ Project Architecture

The project follows a layered structure to keep the application organized and maintainable.

```text
Restaurant-Order-Management-System/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── restaurant/
│       │           ├── dao/
│       │           ├── model/
│       │           └── servlet/
│       │
│       └── webapp/
│           ├── WEB-INF/
│           ├── META-INF/
│           ├── admin.jsp
│           ├── admin_dashboard.jsp
│           ├── admin_home.jsp
│           ├── admin_login.jsp
│           ├── cart.jsp
│           ├── customer_home.jsp
│           ├── customer_login.jsp
│           ├── index.jsp
│           ├── login.jsp
│           ├── menu.jsp
│           ├── order_success.jsp
│           └── orders.jsp
│
└── README.md
```

## 🛠️ Technologies Used

| Technology        | Purpose                                  |
| ----------------- | ---------------------------------------- |
| **Java**          | Core application logic                   |
| **JSP**           | Dynamic web pages                        |
| **Servlets**      | Request handling and application control |
| **JDBC**          | Database connectivity                    |
| **MySQL**         | Data storage                             |
| **HTML/CSS**      | Front-end interface                      |
| **Apache Tomcat** | Application server                       |
| **Eclipse**       | Development environment                  |

## 🔄 Application Workflow

```text
                    ┌─────────────────┐
                    │     Website     │
                    └────────┬────────┘
                             │
                 ┌───────────┴───────────┐
                 │                       │
          ┌──────▼──────┐        ┌──────▼──────┐
          │   Customer  │        │    Admin    │
          └──────┬──────┘        └──────┬──────┘
                 │                       │
          Login / Register          Admin Login
                 │                       │
                 ▼                       ▼
              Menu                  Dashboard
                 │                       │
                 ▼                       │
               Cart                      │
                 │                       │
                 ▼                       │
            Place Order ◄───────────────┘
                 │
                 ▼
          Order Confirmation
                 │
                 ▼
            Order History
```

## ⚙️ Installation & Setup

### 1. Clone the Repository

```bash
git clone https://github.com/priyagkoplar/Restaurant-Order-Management-System.git
```

### 2. Open the Project

Import the project into **Eclipse** as a Dynamic Web Project.

### 3. Configure MySQL

Create a MySQL database and configure the database connection details in the Java database connectivity/DAO configuration.

Example:

```sql
CREATE DATABASE restaurant_db;
```

Then create the required tables for customers, menu items, and orders according to the project database structure.

### 4. Configure Apache Tomcat

Add **Apache Tomcat** as the application server in Eclipse.

Deploy the project on the Tomcat server.

### 5. Run the Application

Start the Tomcat server and open:

```text
http://localhost:8080/Restaurant-Order-Management-System/
```

## 📸 Application Modules

The application contains separate interfaces for:

* Customer Login
* Customer Home
* Restaurant Menu
* Shopping Cart
* Order Confirmation
* Order History
* Admin Login
* Admin Dashboard

## 🎯 Objectives

The main objectives of this project are:

* Digitize restaurant order management.
* Reduce manual order-processing work.
* Provide a simple interface for customers to place orders.
* Provide administrators with centralized control over restaurant operations.
* Store customer and order information in a structured database.
* Demonstrate the implementation of a Java-based web application using MVC-style separation.

## 💡 Key Learning Outcomes

Through this project, I gained practical experience in:

* Java web application development
* JSP and Servlet programming
* JDBC database connectivity
* CRUD operations
* MVC-style application architecture
* Session management
* Form handling and request processing
* MySQL database integration
* Deploying web applications using Apache Tomcat

## 🔮 Future Enhancements

Potential improvements include:

* Online payment integration
* Real-time order tracking
* Email/SMS order notifications
* Role-based access control
* REST API integration
* Responsive mobile-friendly UI
* Restaurant sales and analytics dashboard
* Inventory management
* Docker-based deployment

## 👩‍💻 Author

**Priya G Koplar**

GitHub: [@priyagkoplar](https://github.com/priyagkoplar)

---

⭐ If you find this project useful, consider giving the repository a star!
