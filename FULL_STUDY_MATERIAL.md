# 📚 CrapCart: Complete Developer Study Guide & Architecture Handbook

> **Project Name:** `CrapCart` (ℭ𝔯𝔞𝔭ℭ𝔞𝔯𝔱)  
> **Author:** Jeeva J  
> **Goal:** Complete understanding of how this project works, how code flows from backend to frontend, and how to build & modify it yourself.  
> **Backend Tech:** C# / .NET 10, ASP.NET Core Web API, YARP Reverse Proxy, Entity Framework Core, SQLite  
> **Frontend Tech:** React 19, TypeScript, Redux Toolkit & RTK Query, Material UI (MUI), Vite  
> **Integrations & DevOps:** Stripe (PaymentIntents & Webhooks), Cloudinary, Docker, Cloudflare Tunnel, Postman  

---

## Table of Contents
1. [Module 1: The Big Picture (What did you build?)](#module-1-the-big-picture)
2. [Module 2: Why Microservices? (Monolith vs Microservices)](#module-2-why-microservices)
3. [Module 3: How Your Skills (HTML, CSS, React, C#, Postman, Docker) Connect](#module-3-connecting-your-skills)
4. [Module 4: Deep Dive into Every Backend Service](#module-4-backend-services-deep-dive)
   - [4.1 Gateway.API (Port 7000)](#41-gatewayapi-port-7000)
   - [4.2 Catalog.API (Port 5001)](#42-catalogapi-port-5001)
   - [4.3 Basket.API (Port 5003)](#43-basketapi-port-5003)
   - [4.4 Identity.API (Port 5051)](#44-identityapi-port-5051)
   - [4.5 Ordering.API (Port 5268)](#45-orderingapi-port-5268)
   - [4.6 Payments.API (Port 5025)](#46-paymentsapi-port-5025)
5. [Module 5: Deep Dive into the Frontend (React 19)](#module-5-frontend-deep-dive)
6. [Module 6: Step-by-Step Request Tracing (The Story of a Mouse Click)](#module-6-request-tracing)
7. [Module 7: The Stripe Payment & Webhook Lifecycle](#module-7-stripe-payment-lifecycle)
8. [Module 8: How to Test and Run the Project](#module-8-how-to-run-and-test)
9. [Module 9: Step-by-Step Guide to Adding New Features](#module-9-step-by-step-guide-to-adding-new-features)
10. [Module 10: Common Errors & How to Debug Them](#module-10-common-errors--how-to-debug-them)
11. [Module 11: Developer Glossary (Technical Terms in Simple Words)](#module-11-developer-glossary)

---

# Module 1: The Big Picture

### What is CrapCart?
CrapCart is a full-featured, production-ready **E-Commerce Web Application** (like Amazon or Flipkart). 

A customer can:
1. Visit the store and see products on a responsive 4-column card grid.
2. Search for items by name (e.g., "boots", "gloves") or filter by Brand (e.g., "NetCore", "React") and Type.
3. Click any product to view high-resolution photos, descriptions, and available inventory.
4. Add items with chosen quantities to their cart (stored even for anonymous guest users using a cookie).
5. Apply real promo discount codes.
6. Create an account or sign in securely.
7. Enter a shipping address.
8. Pay securely with a credit card via **Stripe**.
9. Receive an order confirmation and track order history.

---

# Module 2: Why Microservices?

### The Monolith vs Microservices Difference

#### In a traditional "Monolith":
All code lives in **one single project**. Catalog, Cart, Login, and Payments share one single database.
* **The Problem:** If 10,000 users are browsing products on Black Friday, the entire server slows down. If a bug crashes the payment code, the whole website goes down.

#### In "Microservices" (Your Project):
You split the application into **autonomous, independent mini-servers**.
* **Catalog.API:** Only cares about products. Has its own database (`catalog.db`).
* **Basket.API:** Only cares about shopping carts. Has its own database (`basket.db`).
* **Identity.API:** Only cares about users, passwords, and addresses. Has its own database (`identity.db`).
* **Ordering.API:** Only cares about orders. Has its own database (`ordering.db`).
* **Payments.API:** Only cares about talking to Stripe.
* **Gateway.API:** The single entry gate (Reverse Proxy) that directs requests to the right service.

> **Key Rule: Database-per-Service Pattern**  
> Notice that `Catalog.API` cannot directly touch `basket.db`, and `Ordering.API` cannot directly touch `catalog.db`. They communicate through HTTP APIs. This prevents tight database coupling.

---

# Module 3: Connecting Your Skills

Here is how each skill you studied before this project is actively used:

```
┌────────────────────────────────────────────────────────┐
│               1. HTML5 & CSS / MUI v9                  │
│   (Vignette gradient background, fonts, 4-col grid)    │
└──────────────────────────┬─────────────────────────────┘
                           │ Renders inside
┌──────────────────────────▼─────────────────────────────┐
│                    2. React 19                         │
│   (Components, Redux Toolkit, RTK Query, Router)       │
└──────────────────────────┬─────────────────────────────┘
                           │ Sends HTTP JSON requests
┌──────────────────────────▼─────────────────────────────┐
│              3. Gateway.API (YARP - :7000)             │
│   (Intercepts requests & routes to microservices)      │
└──────────────┬───────────────────────────┬─────────────┘
               │                           │
┌──────────────▼─────────────┐ ┌───────────▼─────────────┐
│    4. C# / ASP.NET Core    │ │       5. Postman        │
│ (.NET 10 APIs & EF Core)   │ │ (Used to test APIs      │
│ Controllers, Entities, DBs │ │  independently)         │
└────────────────────────────┘ └─────────────────────────┘
               │
┌──────────────▼─────────────────────────────────────────┐
│                    6. Docker                           │
│   (Packages all 6 C# services into 1 clean container)  │
└────────────────────────────────────────────────────────┘
```

1. **HTML & CSS:** Located in `client/index.html` and `client/src/app/layout/styles.css`. Gives the application its deep red (`#99101f`) to midnight black (`#080102`) atmospheric look and custom fonts.
2. **React:** Lives in `client/src/`. Renders the interactive UI without page reloads. Manages client state with Redux Toolkit.
3. **C# (.NET 10):** Powering all 6 backend services. Writes business logic, calculates prices, and queries SQLite databases with Entity Framework Core (EF Core).
4. **Postman:** The testing tool. Used to send requests like `GET /api/products` or `POST /api/login` to confirm the backend works before writing any React frontend code.
5. **Docker:** Configured in `Dockerfile`. Bundles all .NET microservices and compiles them into a single runnable container image that can be deployed on AWS, Azure, or any VPS.

---

# Module 4: Backend Services Deep Dive

Let's look into each backend service in your project:

### 4.1 Gateway.API (Port 7000)
* **What it is:** A lightweight reverse proxy built with Microsoft **YARP** (Yet Another Reverse Proxy).
* **Why it exists:** The React frontend only ever needs to know **one single URL**: `https://localhost:7000/api`. React doesn't need to track 5 different port numbers.
* **How it works:**
  When a request arrives at `https://localhost:7000`:
  * If the path starts with `/api/products` ➔ forwards to `Catalog.API` (`:5001`)
  * If the path starts with `/api/basket` ➔ forwards to `Basket.API` (`:5003`)
  * If the path starts with `/api/account` or `/api/login` ➔ forwards to `Identity.API` (`:5051`)
  * If the path starts with `/api/orders` ➔ forwards to `Ordering.API` (`:5268`)
  * If the path starts with `/api/payments` ➔ forwards to `Payments.API` (`:5025`)
* **Key feature:** Manages CORS (Cross-Origin Resource Sharing) policies and exposes the `Pagination` header so React can read total pages.

### 4.2 Catalog.API (Port 5001)
* **Database:** `catalog.db` (SQLite)
* **Key Files:**
  * `Entities/Product.cs`: Represents the product table (Id, Name, Description, Price, PictureUrl, Type, Brand, QuantityInStock).
  * `Data/CatalogContext.cs`: The Entity Framework `DbContext`.
  * `Controllers/ProductsController.cs`:
    * `GET /api/products`: Supports search text (`searchTerm`), sorting (`orderBy=priceAsc`), filtering (`brands`, `types`), and pagination (`pageNumber`, `pageSize`).
    * `GET /api/products/{id}`: Returns a single product.
    * `GET /api/products/filters`: Returns all distinct brands and product types.
  * `Services/ImageService.cs`: Connects to Cloudinary to upload and delete product images.

### 4.3 Basket.API (Port 5003)
* **Database:** `basket.db` (SQLite)
* **Key Files:**
  * `Entities/Basket.cs`: Stores `BasketId` (a unique GUID), `ClientSecret`, `PaymentIntentId`, and a list of `BasketItem`s.
  * `Services/DiscountService.cs`: Calls Stripe's promotion code service to check whether a promo code is valid (e.g., 20% off) and returns the discount amount.
  * `Services/CatalogService.cs`: Calls `Catalog.API` over internal HTTP to make sure a product actually exists and verify its real price before adding to the cart.
  * **How Guest Carts Work:** A random `basketId` GUID is generated and stored in the user's browser cookie. Even if the user refreshes or re-opens the browser, their cart items remain!

### 4.4 Identity.API (Port 5051)
* **Database:** `identity.db` (SQLite)
* **Key Files:**
  * `Entities/User.cs`: Inherits from `IdentityUser`. Includes an associated `Address` entity.
  * `Controllers/AccountController.cs`:
    * `POST /api/account/register`: Validates password strength and creates a new user.
    * `POST /api/login`: Signs the user in using secure, HTTP-only authentication cookies.
    * `GET /api/account/user-info`: Returns current user details and role (`Admin` or `Member`).
    * `GET/POST /api/account/address`: Fetches or updates the user's saved shipping address.

### 4.5 Ordering.API (Port 5268)
* **Database:** `ordering.db` (SQLite)
* **Key Files:**
  * `Entities/Order.cs`: Contains `BuyerEmail`, `ShippingAddress`, `OrderDate`, `OrderItems`, `Subtotal`, `DeliveryFee`, `Discount`, and `OrderStatus` (`Pending`, `PaymentReceived`, `PaymentFailed`).
  * `Entities/OrderItem.cs`: Contains an `ItemOrdered` snapshot (ProductId, Name, PictureUrl).
  * **Why snapshot?** If a product's price or name changes in `Catalog.API` next month, old completed orders must NOT change their past prices!
  * `Controllers/OrdersController.cs`:
    * `POST /api/orders`: Converts a basket into a finalized order.
    * `GET /api/orders`: Lists previous orders for the logged-in customer.

### 4.6 Payments.API (Port 5025)
* **Database:** Stateless (no database needed; talks directly to Stripe and other APIs).
* **Key Files:**
  * `Services/PaymentService.cs`: Creates or updates a Stripe `PaymentIntent`.
  * `Controllers/PaymentsController.cs`:
    * `POST /api/payments`: Calculates total amount (`subtotal - discount + deliveryFee`) and requests a `PaymentIntent` from Stripe. Returns the `clientSecret`.
    * `POST /api/payments/webhook`: Listens for asynchronous notifications sent directly from Stripe's servers.

---

# Module 5: Frontend Deep Dive (React 19)

Your frontend is located inside the [`client/`](file:///d:/E-Commerse/client) folder.

### Key Technologies:
* **React 19 + TypeScript:** Ensures type safety (catches bugs before code runs).
* **Vite 8:** Lightning-fast build tool and development server.
* **Redux Toolkit & RTK Query:** Centralized data fetching and caching layer.
* **Material UI (MUI v9):** Pre-built accessible UI components styled with custom red & black theme.
* **React Router v7:** Enables client-side navigation (`/`, `/catalog`, `/catalog/:id`, `/checkout`, `/orders`).

### Key Folder Structure:
```
client/src/
├── app/
│   ├── api/
│   │   ├── baseApi.ts       # Configures base HTTP settings & credentials
│   │   ├── catalogApi.ts    # RTK Query endpoints for products & filters
│   │   ├── basketApi.ts     # RTK Query endpoints for cart operations
│   │   └── accountApi.ts    # RTK Query endpoints for auth & user profile
│   ├── layout/
│   │   ├── App.tsx          # Root layout, background gradient, theme provider
│   │   ├── NavBar.tsx       # Top bar with logo, search input, links & cart badge
│   │   └── styles.css       # Global styles and background definitions
│   ├── routes/
│   │   └── Routes.tsx       # Route definitions & RequireAuth protection guard
│   └── store/
│       └── store.ts         # Redux store combining all slices & API middleware
└── features/
    ├── catalog/             # ProductCard, ProductList, ProductDetails, Filters
    ├── basket/              # BasketPage, BasketSummary
    ├── checkout/            # CheckoutStepper, AddressForm, PaymentForm, Review
    └── account/             # LoginForm, RegisterForm
```

### Why RTK Query is Special:
Instead of writing repetitive `useEffect`, `fetch`, `useState(loading)`, and `useState(error)` in every component, RTK Query handles:
* Automatic caching (if 3 components need the basket, it only makes 1 network call).
* Tag invalidation: When you call `addBasketItem`, RTK Query automatically invalidates the `['Basket']` tag, forcing React to re-fetch the latest cart data everywhere automatically.

---

# Module 6: Request Tracing (The Story of a Mouse Click)

Let's trace what happens behind the scenes for common actions:

### Trace 1: The User Opens the Store (Browsing Products)
1. **User Action:** Customer navigates to `https://localhost:3000`.
2. **React:** `ProductList.tsx` calls `useGetProductsQuery({ pageNumber: 1, pageSize: 8 })`.
3. **HTTP Call:** Browser sends `GET https://localhost:7000/api/products?pageNumber=1&pageSize=8`.
4. **Gateway.API:** Matches `/api/products` and forwards request to `Catalog.API` on `https://localhost:5001`.
5. **Catalog.API:**
   * Receives request in `ProductsController.cs`.
   * Runs EF Core LINQ query on `catalog.db`: `.Skip(0).Take(8).ToListAsync()`.
   * Sets response header: `Pagination: {"currentPage":1,"totalPages":3,"totalCount":18}`.
   * Sends back JSON array of products.
6. **Gateway.API:** Forwards response and exposes `Pagination` header.
7. **React:** Receives products, renders 8 `ProductCard.tsx` items on the 4-column grid.

---

### Trace 2: The User Adds an Item to the Cart
1. **User Action:** User clicks **"ADD TO CART"** on a pair of boots.
2. **React:** Dispatches `addBasketItem({ productId: 3, quantity: 1 })`.
3. **HTTP Call:** Browser sends `POST https://localhost:7000/api/basket/items?productId=3&quantity=1` with `basketId` cookie.
4. **Gateway.API:** Forwards to `Basket.API` (`:5003`).
5. **Basket.API:**
   * Finds or creates a basket in `basket.db` with matching `basketId`.
   * Calls `Catalog.API` internally (`GET https://localhost:5001/api/products/3`) to verify the boots are in stock and check price.
   * Adds the item to `basket.db`.
   * Returns updated basket JSON.
6. **React:** Redux updates the basket state; the navbar shopping cart badge updates from `0` to `1` instantly.

---

# Module 7: Stripe Payment Lifecycle

The checkout and payment process is the most sophisticated part of your application:

```
[1. User enters /checkout]
       │
       ▼
React calls Payments.API: POST /api/payments
       │
       ▼
Payments.API queries Basket.API, gets total ($180.00),
creates Stripe PaymentIntent, and returns `clientSecret`
       │
       ▼
[2. User fills Address & Card Details]
       │
       ▼
React calls Ordering.API: POST /api/orders
Order is saved in ordering.db with status = "Pending"
       │
       ▼
React calls Stripe directly: stripe.confirmPayment(clientSecret)
(Card numbers go directly to Stripe, NOT our server!)
       │
       ▼
Stripe processes card charge successfully
       │
       ▼
[3. Asynchronous Webhook Notification]
Stripe server sends webhook: POST /api/payments/webhook
       │
       ▼
Payments.API verifies cryptographic signature using Webhook Secret
       │
       ▼
Payments.API calls Ordering.API: PUT /api/orders/payment-intent/{id}/status
Order status changes: "Pending" ➔ "PaymentReceived"
       │
       ▼
Basket is cleared & user sees Order Confirmation!
```

> **Why use Webhooks?**  
> If the user's internet disconnects right after clicking "Pay", the browser might close before telling your website that payment worked. The **Stripe Webhook** is a direct server-to-server phone call from Stripe to your backend. Stripe keeps retrying until your server acknowledges it, guaranteeing you never lose an order!

---

# Module 8: How to Test and Run the Project

### 1. Starting Backend Services
In a PowerShell window:
```powershell
cd d:\E-Commerse
.\start-microservices.ps1
```
This opens 6 small windows running each service on its designated port.

### 2. Starting Frontend
In a separate PowerShell window:
```powershell
cd d:\E-Commerse\client
npm run dev
```
Open **`https://localhost:3000`** in your browser.

### 3. Testing with Postman
You can test the APIs in Postman using the Gateway port `7000`:
* **Get Products:** `GET https://localhost:7000/api/products`
* **Get Single Product:** `GET https://localhost:7000/api/products/1`
* **Get Filters:** `GET https://localhost:7000/api/products/filters`
* **Login (Cookie Auth):**
  * `POST https://localhost:7000/api/login?useCookies=true`
  * Body (JSON):
    ```json
    {
      "email": "bob@test.com",
      "password": "Pa$$W0rd"
    }
    ```

### 4. Running with Docker
To build and package all services into a container:
```powershell
cd d:\E-Commerse
docker build -t crapcart-backend .
docker run -d -p 8080:8080 --name crapcart crapcart-backend
```

---

# Module 9: Step-by-Step Guide to Adding New Features

Suppose you want to add a new feature: **"Add a product rating (e.g. 4.5 stars) to each product."**  
Here is the exact step-by-step path from backend database to frontend screen:

### Step 1: Update the C# Entity (Model)
Open `Catalog.API/Entities/Product.cs` and add the new property:
```csharp
public double Rating { get; set; } = 5.0;
```

### Step 2: Update the Database (EF Core Migration)
Open a terminal in `Catalog.API`:
```powershell
cd d:\E-Commerse\Catalog.API
dotnet ef migrations add AddRatingToProduct
dotnet ef database update
```
*(EF Core automatically creates SQL to add the `Rating` column to `catalog.db`)*

### Step 3: Check the C# Controller
Because `ProductsController.cs` returns the `Product` entity directly, `Rating` will automatically be serialized into the output JSON!

### Step 4: Test in Postman
Before touching React, test with Postman:
* Send `GET https://localhost:7000/api/products`
* Inspect the JSON response: verify that `"rating": 5.0` is present.

### Step 5: Update the TypeScript Interface in React
Open `client/src/app/models/product.ts` and add:
```typescript
export interface Product {
    id: number;
    name: string;
    description: string;
    price: number;
    pictureUrl: string;
    type: string;
    brand: string;
    quantityInStock: number;
    rating: number; // <-- New field
}
```

### Step 6: Render in the React Component
Open `client/src/features/catalog/ProductCard.tsx`:
```tsx
import { Rating } from '@mui/material';

// Inside your card JSX:
<Rating value={product.rating} precision={0.5} readOnly size="small" />
```
Now, the star rating appears on every product card!

---

# Module 10: Common Errors & How to Debug Them

### 1. "Access to fetch at 'https://localhost:7000' has been blocked by CORS policy"
* **What it means:** The browser refuses to let the React website (`:3000`) communicate with the backend (`:7000`) because of security restrictions.
* **Where to fix:** `Gateway.API/Program.cs`. Ensure CORS allows `https://localhost:3000` and has `.AllowCredentials()`.

### 2. "404 Not Found" when calling an API
* **Check 1:** Is the microservice actually running? Look at your PowerShell windows.
* **Check 2:** Did you put the route through the Gateway? Check `Gateway.API/appsettings.json`. Make sure the URL pattern matches (e.g. `/api/products/{**catch-all}`).

### 3. "500 Internal Server Error"
* **What it means:** A C# crash or unhandled exception happened in the backend code.
* **Where to look:** Look at the specific PowerShell terminal of that microservice (e.g., `Catalog.API`). The terminal window will print the exact C# red error and line number (e.g. `NullReferenceException` or `SqliteException`).

### 4. "Cookies or Login not persisting"
* Modern browsers require cookies from different ports/domains to have:
  `SameSite = SameSiteMode.None` and `Secure = CookieSecurePolicy.Always` (requires HTTPS).
* This is configured in `Identity.API/Program.cs`.

---

# Module 11: Developer Glossary (Technical Terms in Simple Words)

| Term | What it Means in Everyday English |
| :--- | :--- |
| **API (Application Programming Interface)** | A waiter that takes orders from the customer (React frontend) and brings back food (JSON data) from the kitchen (C# backend). |
| **Reverse Proxy (YARP)** | A security guard at the front entrance who receives all visitors and directs them to the right room, hiding internal doors from public view. |
| **Entity / Model** | A C# class that represents a single table in the database (e.g., `Product.cs` is the blueprint for a product row). |
| **DbContext** | The bridge between C# and the database. It allows you to query tables using C# code (`_context.Products.ToListAsync()`) instead of writing SQL strings. |
| **Migration** | A version control track for your database schema. When you change a C# class, EF Core creates a migration to update the database table columns. |
| **DTO (Data Transfer Object)** | A simplified data class sent across the network containing only what is needed, hiding private database columns. |
| **State (in React)** | The current memory of the website (e.g. what items are in the cart right now, whether the user is logged in). |
| **Redux / RTK Query** | A shared memory box that all React components can read from and write to, preventing you from having to pass data through dozens of layers manually. |
| **Webhook** | An automated phone call from one server to another. Stripe calls your server to say *"The payment went through successfully!"* |
| **Docker Container** | A lightweight virtual box that contains your compiled app and all tools needed to run it, guaranteeing it runs the same on any computer. |
