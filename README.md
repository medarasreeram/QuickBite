# QuickBite – Online Food Ordering and Delivery System

QuickBite is a Java-based food ordering and delivery web application developed using Java, Jakarta Servlets, JSP, JDBC, and MySQL.

The application allows customers to explore popular Bengaluru restaurants, browse food menus, add items to a cart, place orders, and track their orders. It also provides an administrative area to manage restaurants, food items, customers, orders, and reports.

---

## 1. Project Overview

**Project Name:** QuickBite  
**Application Type:** Java Web Application  
**Primary Location:** Bengaluru, Karnataka, India  
**IDE:** Eclipse IDE  
**Java Version:** Java 25  
**Web Server:** Apache Tomcat 10.1.61  
**Database:** MySQL  
**Database Name:** `quickbite_db`  
**Database Connectivity:** JDBC  
**Frontend:** JSP, HTML, CSS, JavaScript  
**Backend:** Java Servlets, Service classes, DAO classes  
**Build Environment:** Eclipse Dynamic Web Project

## 2. Main Features

### Customer Features

- Customer registration and login.
- Browse popular Bengaluru restaurants.
- View restaurants and their food menus.
- Browse food items by restaurant.
- Search for food items.
- Add food items to the shopping cart.
- Update cart quantities.
- View cart subtotal and total.
- Confirm restaurant selection.
- Checkout and place orders.
- Cash on Delivery (COD).
- UPI demonstration payment option.
- View order success details.
- View previous orders.
- View individual order details.
- Track order status.

### Admin Features

- Administrator login and logout.
- Admin dashboard.
- Restaurant management.
- Add and update restaurants.
- Search restaurants.
- Open and close restaurants.
- Activate and deactivate restaurants.
- Food and menu management.
- Add and edit food items.
- Update food availability.
- Manage vegetarian and non-vegetarian food classifications.
- View and manage customer orders.
- Update order and delivery statuses.
- View customer information.
- Generate reports.
- View revenue and order statistics.

## 3. Application Architecture

QuickBite uses a layered Java web application architecture.

The main request flow is:

```text
Customer / Administrator Browser
              |
              v
          JSP Pages
              |
              v
        Java Servlets
              |
              v
         Service Layer
              |
              v
           DAO Layer
              |
              v
          JDBC Driver
              |
              v
         MySQL Database
```

### Presentation Layer

JSP pages display the customer and administrator interfaces.

### Servlet Layer

Servlets receive HTTP requests, process request parameters, communicate with Service classes, and forward or redirect users to the appropriate pages.

### Service Layer

Service classes handle application operations and coordinate with DAO classes.

### DAO Layer

DAO interfaces and their implementations handle database operations through JDBC.

### Model Layer

Model classes represent application data such as users, restaurants, food items, carts, and orders.

### Database Layer

MySQL stores customer accounts, restaurants, categories, food items, orders, payments, and delivery information.

## 4. Complete Project Structure

The following structure is based on the files and packages visible in the Eclipse Project Explorer screenshots.

```text
QuickBite/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── quickbite/
│       │           │
│       │           ├── controller/
│       │           │   ├── AdminCustomerServlet.java
│       │           │   ├── AdminDashboardServlet.java
│       │           │   ├── AdminFoodServlet.java
│       │           │   ├── AdminLoginServlet.java
│       │           │   ├── AdminLogoutServlet.java
│       │           │   ├── AdminOrderServlet.java
│       │           │   ├── AdminReportsServlet.java
│       │           │   ├── AdminRestaurantServlet.java
│       │           │   ├── CartServlet.java
│       │           │   ├── CheckoutServlet.java
│       │           │   ├── DBTestServlet.java
│       │           │   ├── FoodSearchServlet.java
│       │           │   ├── FoodServlet.java
│       │           │   ├── HomeServlet.java
│       │           │   ├── LoginServlet.java
│       │           │   ├── LogoutServlet.java
│       │           │   ├── MyOrdersServlet.java
│       │           │   ├── OrderDetailsServlet.java
│       │           │   ├── OrderSuccessServlet.java
│       │           │   ├── RegisterServlet.java
│       │           │   └── RestaurantServlet.java
│       │           │
│       │           ├── dao/
│       │           │   ├── CategoryDAO.java
│       │           │   ├── FoodDAO.java
│       │           │   ├── OrderDAO.java
│       │           │   ├── OrderItemDAO.java
│       │           │   ├── RestaurantDAO.java
│       │           │   └── UserDAO.java
│       │           │
│       │           ├── dao/impl/
│       │           │   ├── CategoryDAOImpl.java
│       │           │   ├── FoodDAOImpl.java
│       │           │   ├── OrderDAOImpl.java
│       │           │   ├── OrderItemDAOImpl.java
│       │           │   ├── RestaurantDAOImpl.java
│       │           │   └── UserDAOImpl.java
│       │           │
│       │           ├── dto/
│       │           ├── exception/
│       │           ├── filter/
│       │           │
│       │           ├── model/
│       │           │   ├── Cart.java
│       │           │   ├── CartItem.java
│       │           │   ├── Category.java
│       │           │   ├── Food.java
│       │           │   ├── Order.java
│       │           │   ├── OrderItem.java
│       │           │   ├── Restaurant.java
│       │           │   └── User.java
│       │           │
│       │           ├── service/
│       │           │   ├── CartService.java
│       │           │   ├── CartServiceInterface.java
│       │           │   ├── CategoryService.java
│       │           │   ├── CategoryServiceImpl.java
│       │           │   ├── FoodService.java
│       │           │   ├── FoodServiceImpl.java
│       │           │   ├── OrderItemService.java
│       │           │   ├── OrderItemServiceInterface.java
│       │           │   ├── OrderService.java
│       │           │   ├── OrderServiceInterface.java
│       │           │   ├── RestaurantService.java
│       │           │   ├── RestaurantServiceImpl.java
│       │           │   ├── UserService.java
│       │           │   └── UserServiceInterface.java
│       │           │
│       │           └── util/
│       │               ├── AdminAccountSetup.java
│       │               ├── AdminPasswordReset.java
│       │               ├── AdminPasswordTest.java
│       │               ├── DBConnection.java
│       │               ├── DBTest.java
│       │               └── PasswordUtil.java
│       │
│       └── webapp/
│           ├── assets/
│           │   └── images/
│           │       ├── food/
│           │       └── restaurants/
│           │
│           ├── META-INF/
│           │
│           ├── WEB-INF/
│           │   ├── lib/
│           │   │   └── mysql-connector-j-9.3.0.jar
│           │   │
│           │   └── views/
│           │       ├── admin/
│           │       │   ├── customers.jsp
│           │       │   ├── dashboard.jsp
│           │       │   ├── foods.jsp
│           │       │   ├── header.jsp
│           │       │   ├── login.jsp
│           │       │   ├── orders.jsp
│           │       │   ├── reports.jsp
│           │       │   └── restaurants.jsp
│           │       │
│           │       ├── auth/
│           │       │   ├── login.jsp
│           │       │   └── register.jsp
│           │       │
│           │       ├── cart/
│           │       │   ├── cart.jsp
│           │       │   └── confirm-restaurant.jsp
│           │       │
│           │       ├── checkout/
│           │       │   └── checkout.jsp
│           │       │
│           │       ├── food/
│           │       │   └── search-results.jsp
│           │       │
│           │       ├── layout/
│           │       │   ├── footer.jsp
│           │       │   └── header.jsp
│           │       │
│           │       ├── restaurant/
│           │       │   └── menu.jsp
│           │       │
│           │       ├── restaurants.jsp
│           │       ├── my-orders.jsp
│           │       ├── order-details.jsp
│           │       └── order-success.jsp
│           │
│           ├── index.jsp
│           └── web.xml
│
├── Dockerfile
├── .classpath
├── .project
└── .gitignore
```

The `dto`, `exception`, and `filter` package contents are not visible in the screenshots, so their individual class names are not listed here.

## 5. Servlet Documentation

All Servlet names below are taken from the actual Eclipse project screenshots.

### 5.1 Administrator Servlets

| Servlet | Responsibility |
|---|---|
| `AdminCustomerServlet` | Handles administrator customer-management requests. |
| `AdminDashboardServlet` | Handles the administrator dashboard and its summary information. |
| `AdminFoodServlet` | Handles food and menu-item administration. |
| `AdminLoginServlet` | Handles administrator login requests. |
| `AdminLogoutServlet` | Handles administrator logout. |
| `AdminOrderServlet` | Handles administrator order-management requests. |
| `AdminReportsServlet` | Handles administrator reports and revenue information. |
| `AdminRestaurantServlet` | Handles restaurant administration. |

#### AdminDashboardServlet

The dashboard uses the administrator session attribute `loggedInAdmin`.

The previously shared dashboard information includes these request attributes:

- `totalRestaurants`
- `totalFoodItems`
- `totalOrders`
- `totalCustomers`
- `dashboardError`

The dashboard JSP displays the administrator's summary information.

#### AdminRestaurantServlet

Restaurant management includes:

- Adding restaurants.
- Updating restaurant information.
- Searching restaurants.
- Opening and closing restaurants.
- Activating and deactivating restaurants.

The restaurant information handled by the application includes restaurant name, city, description, address, image URL, rating, estimated delivery time, minimum order amount, and open status.

#### AdminFoodServlet

Handles administrator food-management operations.

The known food-management functionality includes adding and editing food items, updating availability, and managing vegetarian and non-vegetarian classifications.

#### AdminOrderServlet

Handles administrator order-management operations.

The admin order interface displays information about customers, restaurants, order amounts, order status, payment status, and delivery details.

#### AdminCustomerServlet

Handles customer-management requests from the administrator area.

#### AdminReportsServlet

The reports page uses the following previously identified request attributes:

- `totalRevenue`
- `todayRevenue`
- `monthlyRevenue`
- `pendingAmount`
- `totalOrders`
- `restaurantPerformance`
- `dailyEarnings`

The application distinguishes total order value from collected revenue. COD orders remain pending until delivery is completed and payment is marked as paid. UPI demonstration orders are marked paid during successful order placement.

#### AdminLoginServlet and AdminLogoutServlet

These Servlets handle administrator authentication and logout operations.

The administrator login page is separate from the customer login page.

### 5.2 Customer and General Servlets

| Servlet | Responsibility |
|---|---|
| `HomeServlet` | Handles homepage requests. |
| `RegisterServlet` | Handles customer registration. |
| `LoginServlet` | Handles customer login. |
| `LogoutServlet` | Handles customer logout. |
| `RestaurantServlet` | Handles restaurant listing. |
| `FoodServlet` | Handles food/menu requests. |
| `FoodSearchServlet` | Handles food-search requests. |
| `CartServlet` | Handles shopping-cart operations. |
| `CheckoutServlet` | Handles customer checkout and order placement. |
| `MyOrdersServlet` | Handles customer order-history requests. |
| `OrderDetailsServlet` | Handles individual order-detail requests. |
| `OrderSuccessServlet` | Handles successful order-result requests. |
| `DBTestServlet` | Provides a database-connection test endpoint. |

#### CheckoutServlet

Previously shared implementation details establish that `CheckoutServlet` belongs to `com.quickbite.controller` and uses the `/checkout` mapping.

The checkout flow uses:

- `OrderService`
- `OrderServiceInterface`
- `Cart`
- `User`

The session attributes involved include:

- `loggedInUser`
- `cart`
- `lastOrderId`

After successful order placement, the application redirects to:

```text
/order-success?orderId=...
```

The cart is cleared after successful order placement.

#### FoodSearchServlet

Handles food-search requests.

The food DAO provides a search operation using a search string. Search results are displayed through:

```text
/WEB-INF/views/food/search-results.jsp
```

#### RestaurantServlet

Handles restaurant-listing requests. The restaurant DAO includes the method:

```java
getBengaluruRestaurants()
```

#### MyOrdersServlet and OrderDetailsServlet

These customer-side Servlets support retrieving the customer's previous orders and viewing individual order information.

#### OrderSuccessServlet

Displays the result of a successful order using the order identifier and the payment information available to the application.

## 6. DAO Layer

The DAO layer separates database operations from the request-handling code.

### DAO Interfaces

| Interface | Purpose |
|---|---|
| `CategoryDAO` | Defines category database operations. |
| `FoodDAO` | Defines food-item database operations. |
| `OrderDAO` | Defines order database operations. |
| `OrderItemDAO` | Defines order-item database operations. |
| `RestaurantDAO` | Defines restaurant database operations. |
| `UserDAO` | Defines user database operations. |

### DAO Implementations

| Implementation | Purpose |
|---|---|
| `CategoryDAOImpl` | Implements category database operations. |
| `FoodDAOImpl` | Implements food database operations. |
| `OrderDAOImpl` | Implements order persistence and retrieval. |
| `OrderItemDAOImpl` | Implements order-item database operations. |
| `RestaurantDAOImpl` | Implements restaurant database operations. |
| `UserDAOImpl` | Implements user database operations. |

### Known FoodDAO Operations

The previously shared `FoodDAO` interface contains:

```java
List<Food> getFoodsByRestaurant(long restaurantId);

List<Food> searchFoods(String keyword);
```

`FoodDAOImpl` uses `DBConnection`, maps result rows through `mapFood(ResultSet)`, and works with the `food_items`, `restaurants`, and `categories` tables. Its menu retrieval logic filters unavailable food items.

### Known OrderDAO Operations

The previously shared `OrderDAO` interface contains:

```java
placeOrder(...);

getOrdersByUserId(...);

getAllOrders(...);

updateOrderStatus(...);
```

`OrderDAOImpl` handles order persistence and retrieval, maps database records into application objects, and works with:

- `orders`
- `order_items`
- `payments`
- `deliveries`

The exact parameter and return types should be read from the current Java interfaces.

## 7. Service Layer

The Service layer coordinates application operations between Servlets and DAO implementations.

The following service files are visible in the project.

| Service file | Responsibility |
|---|---|
| `CartService.java` | Cart-related service operations. |
| `CartServiceInterface.java` | Cart service contract. |
| `CategoryService.java` | Category service operations. |
| `CategoryServiceImpl.java` | Category service implementation. |
| `FoodService.java` | Food service operations. |
| `FoodServiceImpl.java` | Food service implementation. |
| `OrderItemService.java` | Order-item service operations. |
| `OrderItemServiceInterface.java` | Order-item service contract. |
| `OrderService.java` | Order service operations. |
| `OrderServiceInterface.java` | Order service contract. |
| `RestaurantService.java` | Restaurant service operations. |
| `RestaurantServiceImpl.java` | Restaurant service implementation. |
| `UserService.java` | User service operations. |
| `UserServiceInterface.java` | User service contract. |

The previously shared `FoodServiceImpl` uses `FoodDAO` and `FoodDAOImpl` to retrieve restaurant menus and food-search results.

The order service coordinates order placement, customer order retrieval, administrator order retrieval, order-status updates, and payment-status updates.

## 8. Model Layer

The following model files are visible in the Eclipse project.

| Model | Purpose |
|---|---|
| `Cart.java` | Represents the customer's shopping cart. |
| `CartItem.java` | Represents an individual item in the cart. |
| `Category.java` | Represents a food category. |
| `Food.java` | Represents a food/menu item. |
| `Order.java` | Represents an order. |
| `OrderItem.java` | Represents an individual item belonging to an order. |
| `Restaurant.java` | Represents a restaurant. |
| `User.java` | Represents a customer or application user. |

These models carry application data between the Servlet, Service, and DAO layers.

## 9. Utility Classes

The following utility classes are visible in the project.

| Utility | Purpose |
|---|---|
| `AdminAccountSetup.java` | Administrator account setup utility. |
| `AdminPasswordReset.java` | Administrator password-reset utility. |
| `AdminPasswordTest.java` | Administrator password-testing utility. |
| `DBConnection.java` | Provides JDBC database connectivity. |
| `DBTest.java` | Database connection testing utility. |
| `PasswordUtil.java` | Password-related utility operations. |

`DBConnection` is the central database-connection utility used by DAO implementations.

Database credentials should be supplied securely through deployment environment variables rather than committed to a public source repository.

## 10. JSP Pages

JSP pages provide the customer and administrator interfaces.

### Customer JSP Pages

| JSP | Purpose |
|---|---|
| `index.jsp` | Main homepage. |
| `auth/login.jsp` | Customer login interface. |
| `auth/register.jsp` | Customer registration interface. |
| `restaurants.jsp` | Restaurant listing interface. |
| `restaurant/menu.jsp` | Restaurant food menu. |
| `food/search-results.jsp` | Food-search results. |
| `cart/cart.jsp` | Shopping-cart interface. |
| `cart/confirm-restaurant.jsp` | Restaurant confirmation interface. |
| `checkout/checkout.jsp` | Checkout interface. |
| `my-orders.jsp` | Customer order history. |
| `order-details.jsp` | Individual order information. |
| `order-success.jsp` | Successful order confirmation. |

### Administrator JSP Pages

| JSP | Purpose |
|---|---|
| `admin/login.jsp` | Administrator login. |
| `admin/dashboard.jsp` | Administrator dashboard. |
| `admin/restaurants.jsp` | Restaurant management. |
| `admin/foods.jsp` | Food and menu management. |
| `admin/orders.jsp` | Order management. |
| `admin/customers.jsp` | Customer management. |
| `admin/reports.jsp` | Reports and revenue information. |
| `admin/header.jsp` | Shared administrator header. |

### Shared JSP Components

| JSP | Purpose |
|---|---|
| `layout/header.jsp` | Shared customer-side header. |
| `layout/footer.jsp` | Shared customer-side footer. |

Customer pages include the shared header and footer to maintain consistent application styling.

## 11. Database Design

The previously discussed QuickBite database contains these eight main tables:

1. `users`
2. `restaurants`
3. `categories`
4. `food_items`
5. `orders`
6. `order_items`
7. `payments`
8. `deliveries`

### Restaurants Table

Previously identified columns:

| Column | Purpose |
|---|---|
| `restaurant_id` | Restaurant identifier. |
| `owner_user_id` | Restaurant owner reference. |
| `restaurant_name` | Restaurant name. |
| `description` | Restaurant description. |
| `address` | Restaurant address. |
| `city` | Restaurant city. |
| `image_url` | Restaurant image location. |
| `rating` | Restaurant rating. |
| `estimated_delivery_minutes` | Estimated delivery time. |
| `minimum_order_amount` | Minimum order amount. |
| `is_open` | Restaurant open/closed status. |
| `status` | Restaurant activation status. |

### Food Items Table

Previously identified columns:

| Column | Purpose |
|---|---|
| `food_id` | Food-item identifier. |
| `restaurant_id` | Associated restaurant. |
| `category_id` | Associated category. |
| `food_name` | Food-item name. |
| `description` | Food description. |
| `price` | Food price. |
| `image_url` | Food image location. |
| `is_vegetarian` | Vegetarian classification. |
| `is_available` | Food availability. |
| `preparation_minutes` | Preparation time. |

### Orders Table

Previously identified columns:

| Column | Purpose |
|---|---|
| `order_id` | Order identifier. |
| `user_id` | Customer identifier. |
| `restaurant_id` | Restaurant identifier. |
| `address_id` | Delivery-address reference. |
| `coupon_id` | Coupon reference. |
| `subtotal` | Order subtotal. |
| `delivery_fee` | Delivery fee. |
| `tax_amount` | Tax amount. |
| `discount_amount` | Discount amount. |
| `total_amount` | Final order amount. |
| `order_status` | Order processing status. |
| `payment_status` | Payment status. |
| `delivery_address_snapshot` | Delivery address stored with the order. |
| `placed_at` | Order placement timestamp. |

### Other Tables

- `users`: Stores application user information.
- `categories`: Stores food categories.
- `order_items`: Stores individual food items belonging to an order.
- `payments`: Stores payment-related information.
- `deliveries`: Stores delivery-related information.

The complete column definitions, foreign-key constraints, indexes, and SQL statements for these remaining tables require verification against the actual database schema.

## 12. Important Application Workflows

### Customer Registration and Login

```text
Customer
   |
   v
Registration / Login JSP
   |
   v
RegisterServlet / LoginServlet
   |
   v
User Service
   |
   v
User DAO
   |
   v
MySQL users table
   |
   v
Customer session
```

The customer session uses the `loggedInUser` attribute.

### Restaurant Browsing

```text
Customer
   |
   v
HomeServlet / RestaurantServlet
   |
   v
Restaurant Service
   |
   v
Restaurant DAO
   |
   v
MySQL restaurants table
   |
   v
Restaurant listing JSP
   |
   v
Restaurant menu
```

The application includes popular Bengaluru restaurants and their restaurant-specific menus.

### Food Search

```text
Search Request
      |
      v
FoodSearchServlet
      |
      v
Food Service
      |
      v
FoodDAO
      |
      v
FoodDAOImpl
      |
      v
MySQL food_items
      |
      v
Search Results JSP
```

### Cart Operations

```text
Restaurant Menu
      |
      v
Add Food Item
      |
      v
CartServlet
      |
      v
Cart / CartItem
      |
      v
Session Cart
      |
      v
Cart JSP
```

The cart maintains item quantities and calculates the cart total.

### Checkout and Order Placement

```text
Customer Cart
      |
      v
CheckoutServlet
      |
      v
Checkout JSP
      |
      v
Order Service
      |
      v
Order DAO
      |
      v
MySQL
      |
      v
Order Success
```

The checkout flow uses the logged-in customer and cart information to create an order.

The application supports COD and a UPI demonstration payment option.

### Order Management

```text
Customer Order
      |
      v
MyOrdersServlet
      |
      v
Order Service
      |
      v
Order DAO
      |
      v
Orders / Order Items
      |
      v
Order History JSP
```

Customers can view their previous orders and individual order details.

### Administrator Workflow

```text
Administrator Login
        |
        v
AdminLoginServlet
        |
        v
Admin Session
        |
        v
Admin Dashboard
        |
        +---- Restaurant Management
        |
        +---- Food Management
        |
        +---- Order Management
        |
        +---- Customer Management
        |
        +---- Reports
        |
        v
AdminLogoutServlet
```

## 13. Payment and Revenue Logic

QuickBite supports two payment options.

### Cash on Delivery (COD)

- The customer places an order.
- The payment remains pending.
- The order is processed through the delivery workflow.
- When the order is delivered and payment is collected, the payment status is updated to `PAID`.

### UPI Demonstration Payment

- The customer selects the UPI demonstration option.
- The application processes the demonstration checkout flow.
- The order's payment status is marked `PAID` after successful order placement.

This is a demonstration payment implementation, not a connection to a live UPI payment gateway.

### Revenue Reporting

The application distinguishes:

**Total Order Value:** The total value of orders, regardless of whether payment has been collected.

**Revenue Collected:** The value of orders whose payment status is `PAID`.

Pending COD payments should not be counted as collected revenue.

## 14. Bengaluru Restaurant Data

QuickBite was designed to list popular Bengaluru restaurants and organize their food items by restaurant.

The previously configured restaurant list includes:

1. MTR
2. Vidyarthi Bhavan
3. CTR Shri Sagar
4. Brahmins Coffee Bar
5. Meghana Foods
6. Empire Restaurant
7. Koshys
8. Karavalli
9. Toit
10. The Only Place
11. Oota Bangalore
12. Mangalore Pearl
13. Priyadarshini Restaurant
14. Chalukya Samrat Restaurant
15. Bengaluru Cafe
16. ABs Absolute Barbecues
17. South Thindis
18. Deccan Paradise
19. South Ruchis Square
20. Sree Krishna Kafe

Restaurant menus and prices should be based on verified restaurant information and maintained in the database. They should not be treated as permanently hardcoded sample data.

## 15. Application Design

QuickBite uses a consistent visual design across customer and administrator pages.

### Color Palette

| Color | Hex Code |
|---|---|
| Cream | `#FFF8ED` |
| Orange | `#F07836` |
| Forest Green | `#244C3A` |
| Charcoal | `#292824` |
| Gold | `#E8B95D` |

### Fonts

- DM Sans
- Poppins

### Branding

The application logo is:

**QuickBite.**

The final dot is part of the logo.

## 16. Local Development Setup

### Prerequisites

- Eclipse IDE with Java and Web Tools support.
- Java JDK 25.
- Apache Tomcat 10.1.
- MySQL Server.
- MySQL Connector/J 9.3.0.

### Step 1: Clone the Repository

```bash
git clone https://github.com/medarasreeram/QuickBite.git
```

### Step 2: Import into Eclipse

1. Open Eclipse.
2. Select File → Import.
3. Select Existing Projects into Workspace.
4. Select the extracted QuickBite project directory.
5. Finish the import.

QuickBite is an Eclipse Dynamic Web Project, not a Maven project.

### Step 3: Configure Java

Set the project JRE to Java 25.

### Step 4: Configure Tomcat

1. Add Apache Tomcat 10.1 to Eclipse.
2. Configure the Tomcat server runtime.
3. Add the QuickBite project to the server.
4. Start the server.

### Step 5: Configure MySQL

Create the database:

```sql
CREATE DATABASE quickbite_db;
```

Import or execute the project's database schema
