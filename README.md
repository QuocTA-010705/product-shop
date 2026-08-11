# 🛒 Java Web Shopping System (Workshop 02)

## 1. Introduction
This project is a **Java Web Application** developed using **Servlet, JSP, and MVC architecture**.  
The system simulates a simple **online shopping website** where users can browse products, add them to cart, and place orders.  
Administrators can manage products, categories, and user accounts.

---

# 2. System Architecture

The project follows the **MVC (Model - View - Controller)** pattern.

## Model
Contains business logic and data entities.

Entities:
- Accounts
- Products
- Categories
- Orders
- OrderDetails
- Cart
- ViewHistory

Services:
- ProductService
- CartService
- OrderService
- ViewHistoryService

---

## View
Implemented using **JSP pages**.

Main pages include:
- Home page
- Product list page
- Product detail page
- Cart page
- Order page
- Admin management pages

---

## Controller
Servlets handle requests and connect **Model** with **View**.

Examples:
- HomeController
- ProductManageController
- CartManageController
- OrderController
- LoginAccountController

---

# 3. Main Features

## 3.1 Authentication
Users can create accounts and log into the system.

Functions:
- Register new account
- Login
- Logout
- Session management
- Login validation

Controllers:
- LoginAccountController
- LogoutAccountController
- RegisterAccountController

---

# 3.2 Product Browsing

Users can browse products available in the system.

Functions:
- View product list
- View product details
- Filter products by category

Controllers:
- HomeController
- ProductUserController
- ProductDetailController

---

# 3.3 Product Management (Admin)

Admins can manage store products.

Functions:
- Add new product
- Update product information
- Delete product
- View product list

Controller:
- ProductManageController

---

# 3.4 Category Management (Admin)

Admins manage product categories.

Functions:
- Add category
- Update category
- Delete category
- View category list

Controllers:
- CategoryManageController
- ListCategoriesController

---

# 3.5 Shopping Cart

Users can manage products before ordering.

Functions:
- Add product to cart
- Update quantity
- Remove product
- View cart

Controller:
- CartManageController

Service:
- CartService

---

# 3.6 Order System

Users can place orders after selecting products.

Functions:
- Create order
- View order details
- View order history

Controllers:
- OrderController
- OrderDetailController
- OrderedListController

Services:
- OrderService

---

# 3.7 Recently Viewed Products

The system stores products that users recently viewed.

Functions:
- Save viewed product history
- Display recently viewed products

Entity:
- ViewHistory

Controller:
- ProductDetailController

---

# 4. Security Features

## Filters

The system uses several filters for security and request handling:

- **AuthFilter**
  - Restricts access to authenticated users

- **RoleFilter**
  - Allows only admin users to access admin pages

- **CartFilter**
  - Validates cart requests

- **EncodingFilter**
  - Ensures UTF-8 encoding for Vietnamese characters

---

# 5. Database

Main tables:

- Accounts
- Products
- Categories
- Orders
- OrderDetails
- Cart
- ViewHistory

Database script:

```
ScriptDB.sql
```

---

# 6. Technologies Used

- Java Servlet
- JSP
- JSTL
- JPA
- SQL Database
- Apache Tomcat
- NetBeans IDE

---

# 7. How to Run the Project

### Step 1: Import Project
Import the project into **NetBeans IDE**.

### Step 2: Setup Database
Run the database script:

```
ScriptDB.sql
```

### Step 3: Configure Database Connection
Update database connection settings in the project configuration.

### Step 4: Deploy to Server
Deploy the project to **Apache Tomcat**.

### Step 5: Run Application
Open browser and access:

```
http://localhost:8080/<project-name>
```

---

# 8. Project Structure

```
src/
├───nbproject
│   └───private
├───src
│   ├───conf
│   └───java
│       ├───controller
│       │   └───exceptions
│       ├───filter
│       ├───model
│       │   ├───entities
│       │   └───services
│       └───utilities
├───test
└───web
    ├───components
    ├───error
    ├───images
    │   └───sanPham
    ├───META-INF
    ├───private_pages
    │   ├───account
    │   ├───category
    │   ├───home
    │   └───product
    ├───styles
    └───WEB-INF
```

---

# 9. Author

Student: **Tran Ai Quoc**  
Course: **Java Web Application Development**