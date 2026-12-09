# PowerShell script to generate both formatted .docx and .doc (Word) files for CrapCart Interview Guide

$outputDir = "D:\E-Commerse"
$docHtmlPath = Join-Path $outputDir "CrapCart_Interview_Questions_and_Answers.doc"
$docxPath = Join-Path $outputDir "CrapCart_Interview_Questions_and_Answers.docx"

# Remove test file if exists
if (Test-Path "D:\E-Commerse\test_doc.docx") { Remove-Item -Force "D:\E-Commerse\test_doc.docx" }

# HTML content formatted specifically for Microsoft Word
$wordHtml = @"
<html xmlns:o='urn:schemas-microsoft-com:office:office' xmlns:w='urn:schemas-microsoft-com:office:word' xmlns='http://www.w3.org/TR/REC-html40'>
<head>
<meta charset="utf-8">
<title>CrapCart - Interview Questions & Answers Playbook</title>
<!--[if gte mso 9]>
<xml>
 <w:WordDocument>
  <w:View>Print</w:View>
  <w:Zoom>100</w:Zoom>
  <w:DoNotOptimizeForBrowser/>
 </w:WordDocument>
</xml>
<![endif]-->
<style>
  @page {
    size: 21.0cm 29.7cm;
    margin: 2.0cm 2.0cm 2.0cm 2.0cm;
    mso-page-orientation: portrait;
  }
  body {
    font-family: 'Calibri', 'Segoe UI', Arial, sans-serif;
    font-size: 11pt;
    line-height: 1.5;
    color: #1e293b;
    background-color: #ffffff;
  }
  .title-box {
    background-color: #0f172a;
    color: #ffffff;
    padding: 24px;
    margin-bottom: 24px;
    border-radius: 8px;
  }
  .title-box h1 {
    font-size: 24pt;
    font-weight: bold;
    color: #ffffff;
    margin: 0 0 8px 0;
  }
  .title-box p {
    font-size: 12pt;
    color: #94a3b8;
    margin: 0;
  }
  .meta-table {
    width: 100%;
    margin-top: 14px;
    border-top: 1px solid #334155;
    padding-top: 10px;
  }
  .meta-table td {
    border: none;
    padding: 4px 0;
    color: #cbd5e1;
    font-size: 10pt;
  }
  .meta-table td strong {
    color: #f8fafc;
  }
  h2 {
    font-size: 15pt;
    color: #0f172a;
    border-bottom: 2px solid #0284c7;
    padding-bottom: 4px;
    margin-top: 28px;
    margin-bottom: 12px;
  }
  .section-tag {
    background-color: #0284c7;
    color: #ffffff;
    padding: 2px 8px;
    border-radius: 4px;
    font-size: 10pt;
    font-weight: bold;
    margin-right: 6px;
  }
  .qa-box {
    border: 1px solid #cbd5e1;
    border-left: 5px solid #0284c7;
    background-color: #f8fafc;
    padding: 14px 18px;
    margin-bottom: 18px;
    border-radius: 0 6px 6px 0;
  }
  .question {
    font-size: 12pt;
    font-weight: bold;
    color: #0f172a;
    margin-bottom: 8px;
  }
  .analogy-box {
    background-color: #f0fdf4;
    border-left: 3px solid #16a34a;
    padding: 8px 12px;
    margin: 8px 0;
    font-size: 10pt;
    color: #166534;
  }
  .answer {
    font-size: 10.5pt;
    color: #334155;
    line-height: 1.55;
  }
  .answer strong {
    color: #0f172a;
  }
  .key-takeaway {
    background-color: #fef3c7;
    border: 1px solid #fde68a;
    padding: 6px 10px;
    margin-top: 10px;
    border-radius: 4px;
    font-size: 9.5pt;
    color: #92400e;
  }
  table.data-table {
    width: 100%;
    border-collapse: collapse;
    margin: 14px 0;
    font-size: 10pt;
  }
  table.data-table th {
    background-color: #0f172a;
    color: #ffffff;
    padding: 8px 10px;
    border: 1px solid #0f172a;
    text-align: left;
  }
  table.data-table td {
    padding: 8px 10px;
    border: 1px solid #cbd5e1;
  }
  table.data-table tr:nth-child(even) td {
    background-color: #f1f5f9;
  }
  pre {
    background-color: #0f172a;
    color: #38bdf8;
    padding: 12px;
    border-radius: 6px;
    font-family: Consolas, monospace;
    font-size: 9pt;
    line-height: 1.4;
  }
  code {
    background-color: #e2e8f0;
    color: #0f172a;
    padding: 2px 4px;
    border-radius: 3px;
    font-family: Consolas, monospace;
    font-size: 9.5pt;
  }
  .page-break {
    page-break-before: always;
  }
</style>
</head>
<body>

<div class="title-box">
  <h1>CrapCart E-Commerce Platform</h1>
  <p>Complete Interview Question &amp; Answer Playbook (Easy-to-Understand Guide)</p>
  <table class="meta-table">
    <tr>
      <td>Candidate: <strong>Jeeva J</strong></td>
      <td>Role: <strong>Full Stack .NET &amp; React Developer</strong></td>
    </tr>
    <tr>
      <td>Architecture: <strong>.NET 10 Microservices + YARP API Gateway</strong></td>
      <td>Frontend: <strong>React 19, TypeScript, RTK Query &amp; Material UI</strong></td>
    </tr>
    <tr>
      <td>Payments: <strong>Stripe PaymentIntents &amp; Verified Webhooks</strong></td>
      <td>Databases: <strong>Database-per-Service (SQLite / EF Core)</strong></td>
    </tr>
  </table>
</div>

<p><em>This playbook is designed to help you explain every technical detail of your project smoothly during technical interviews. Each question includes a <strong>Simple Concept / Real-World Analogy</strong> so you understand the core idea, a <strong>Fluent Answer</strong> you can speak in the interview, and <strong>Key Takeaways</strong> to remember.</em></p>

<!-- SECTION 1 -->
<h2><span class="section-tag">PART 1</span> The 60-Second Project Pitch &amp; High-Level Architecture</h2>

<div class="qa-box">
  <div class="question">Q1: Can you give me a brief overview of this project? What does it do, and what is the tech stack?</div>
  <div class="analogy-box">
    <strong>💡 Core Idea:</strong> Give a crisp, 1-minute elevator pitch highlighting the business domain, architecture style, and technical stack.
  </div>
  <div class="answer">
    "<strong>CrapCart</strong> is a full-stack, distributed e-commerce platform that I engineered using <strong>ASP.NET Core (.NET 10)</strong> on the backend and <strong>React 19 with TypeScript</strong> on the frontend.<br><br>
    Instead of building a single monolith, I designed it as a <strong>Microservices architecture</strong> composed of 5 autonomous backend services:
    <ul>
      <li><strong>Catalog.API</strong> for product management, filtering, and Cloudinary image uploads.</li>
      <li><strong>Basket.API</strong> for persistent shopping carts and Stripe coupon validation.</li>
      <li><strong>Identity.API</strong> for authentication and role-based permissions (Admin vs Member).</li>
      <li><strong>Ordering.API</strong> for order lifecycle and snapshotting historical order items.</li>
      <li><strong>Payments.API</strong> for Stripe PaymentIntents and automated webhook processing.</li>
    </ul>
    All client requests go through a unified <strong>YARP (Yet Another Reverse Proxy) API Gateway</strong> on port 7000. On the frontend, I used <strong>Material UI</strong> with a custom high-contrast theme, <strong>Redux Toolkit &amp; RTK Query</strong> for automatic caching and tag invalidation, and <strong>React Hook Form with Zod</strong> for schema validation."
  </div>
  <div class="key-takeaway">
    <strong>🔑 Key Takeaways:</strong> Mention .NET 10, React 19, 5 microservices, YARP API Gateway, Database-per-service, and Stripe.
  </div>
</div>

<div class="qa-box">
  <div class="question">Q2: Why did you choose a Microservices architecture instead of a Monolith?</div>
  <div class="analogy-box">
    <strong>💡 Real-World Analogy:</strong> Think of a department store. If the checkout counter has a computer glitch, customers can still browse clothes and put items in their cart. In a monolith, if one department crashes, the entire store closes.
  </div>
  <div class="answer">
    "I chose microservices primarily for <strong>independent scalability</strong> and <strong>domain isolation</strong>:
    <ol>
      <li><strong>Traffic Discrepancy:</strong> In e-commerce, browsing products and updating shopping carts happens 50 to 100 times more frequently than placing an order or registering an account. With microservices, we can scale up the Catalog and Basket services independently without wasting resources scaling the Ordering or Identity services.</li>
      <li><strong>Fault Isolation:</strong> If the payment service experiences latency or temporary failure with third-party APIs, users can still freely search the catalog, view product details, and manage their carts.</li>
      <li><strong>Team Agility:</strong> Different developers or teams can build, test, and deploy features in the Catalog service without redeploying the entire platform."
    </ol>
  </div>
  <div class="key-takeaway">
    <strong>🔑 Key Takeaways:</strong> Independent scaling, fault isolation, and decoupled deployments.
  </div>
</div>

<div class="qa-box">
  <div class="question">Q3: What is YARP, and what role does it play as an API Gateway?</div>
  <div class="analogy-box">
    <strong>💡 Real-World Analogy:</strong> YARP is like a hotel front-desk concierge. Guests never wander into the hotel kitchen or laundry room directly; they ask the receptionist, who directs requests to the right department.
  </div>
  <div class="answer">
    "<strong>YARP</strong> stands for <em>Yet Another Reverse Proxy</em>, an open-source, highly performant reverse proxy library built by Microsoft for .NET.<br><br>
    In this project, YARP acts as the <strong>API Gateway (Gateway.API on port 7000)</strong>. Its responsibilities are:
    <ul>
      <li><strong>Centralized Ingress &amp; Routing:</strong> The React frontend doesn't need to know that Catalog is on 5001, Basket is on 5003, and Orders is on 5268. The client simply calls <code>https://localhost:7000/api/...</code>. YARP inspects the URL pattern and forwards it internally.</li>
      <li><strong>Unified CORS Management:</strong> Instead of configuring Cross-Origin Resource Sharing on every single microservice, CORS is handled once at the Gateway level to allow localhost and Vercel domains with credentials.</li>
      <li><strong>Header Exposition:</strong> YARP exposes custom headers like <code>Pagination</code> to the browser, allowing the frontend to read page counts and total item counts cleanly.</li>
      <li><strong>Security Boundary:</strong> Internal microservice ports are never exposed to the outside world, minimizing our attack surface."
    </ul>
  </div>
  <div class="key-takeaway">
    <strong>🔑 Key Takeaways:</strong> Single entry point, path-based routing, centralized CORS, and protected internal ports.
  </div>
</div>

<!-- SECTION 2 -->
<div class="page-break"></div>
<h2><span class="section-tag">PART 2</span> Databases &amp; Entity Framework Core</h2>

<div class="qa-box">
  <div class="question">Q4: What is the 'Database-per-Service' pattern, and why did you use it?</div>
  <div class="analogy-box">
    <strong>💡 Core Idea:</strong> Each service has its own private database file (catalog.db, basket.db, identity.db, ordering.db). No service is allowed to directly read or write to another service's database.
  </div>
  <div class="answer">
    "The <strong>Database-per-Service</strong> pattern ensures that each microservice completely owns its data store. For example, <code>Catalog.API</code> owns <code>catalog.db</code>, and <code>Ordering.API</code> owns <code>ordering.db</code>.<br><br>
    If all services shared one centralized database, any change to a table schema in Catalog could break Queries in Ordering. Furthermore, database connections and table locks would become a single point of failure. By keeping databases separate, each service can evolve its schema independently and even switch database engines (e.g. moving Basket to Redis) without affecting any other service."
  </div>
  <div class="key-takeaway">
    <strong>🔑 Key Takeaways:</strong> Schema isolation, zero database coupling, independent evolution of data models.
  </div>
</div>

<div class="qa-box">
  <div class="question">Q5: If each service has its own database, how do you handle orders without cross-database joins?</div>
  <div class="analogy-box">
    <strong>💡 Real-World Analogy:</strong> When a supermarket prints your paper receipt, it prints the price you paid today ($10). It doesn't print a live link to the store's stock system. Even if the store raises the price to $12 tomorrow, your receipt still says $10.
  </div>
  <div class="answer">
    "In microservices, executing SQL joins across different databases is an anti-pattern. I solved this using two techniques:
    <ol>
      <li><strong>Data Snapshotting:</strong> When an order is created in <code>Ordering.API</code>, we don't store a foreign key pointing to the catalog product table. Instead, we snapshot the exact product name, picture URL, and unit price into an <code>OrderItem</code> entity inside <code>ordering.db</code>. This guarantees historical financial accuracy—even if the catalog item is renamed, deleted, or repriced later.</li>
      <li><strong>Typed HTTP Inter-Service Communication:</strong> When services need live data from each other (e.g. when <code>Payments.API</code> needs to calculate the order total from the customer's cart), it calls <code>Basket.API</code> over internal HTTP using a typed client (<code>BasketClient</code>) registered with <code>IHttpClientFactory</code>."
    </ol>
  </div>
  <div class="key-takeaway">
    <strong>🔑 Key Takeaways:</strong> Snapshotting for historical data accuracy; Typed HTTP clients via IHttpClientFactory for real-time reads.
  </div>
</div>

<!-- SECTION 3 -->
<div class="page-break"></div>
<h2><span class="section-tag">PART 3</span> Shopping Cart &amp; Guest State Management</h2>

<div class="qa-box">
  <div class="question">Q6: How does the shopping basket work for guest users who haven't logged in yet?</div>
  <div class="analogy-box">
    <strong>💡 Real-World Analogy:</strong> When you enter a physical supermarket, you grab a metal shopping cart with a number stamped on it. You don't show ID to use the cart. When you reach checkout, that cart's number is linked to your receipt.
  </div>
  <div class="answer">
    "We use a persistent client-side identifier:
    <ul>
      <li>In the frontend ([catalogApi.ts](file:///d:/E-Commerse/client/src/features/catalog/catalogApi.ts)), the function <code>getBasketId()</code> checks <code>localStorage</code> and cookies for an existing <code>basketId</code>.</li>
      <li>If none exists, it generates a unique GUID using <code>crypto.randomUUID()</code> and saves it in cookies with a 7-day expiration and <code>SameSite: Lax</code>.</li>
      <li>Every request to add, update, or fetch basket items passes this <code>basketId</code>.</li>
      <li>When an anonymous user adds items and closes the browser, their cart remains intact when they return. When they eventually log in and reach checkout, that same <code>basketId</code> is used to generate the Stripe PaymentIntent and create the final order."
    </ul>
  </div>
  <div class="key-takeaway">
    <strong>🔑 Key Takeaways:</strong> Persistent GUID via cookies &amp; localStorage, seamless guest-to-customer transition.
  </div>
</div>

<div class="qa-box">
  <div class="question">Q7: How do you prevent a malicious user from editing the price of an item in their cart?</div>
  <div class="analogy-box">
    <strong>💡 Core Idea:</strong> Never trust the client with prices. The frontend only sends the ProductId and Quantity. The backend looks up the real price.
  </div>
  <div class="answer">
    "When a user clicks 'Add to Cart', the frontend only submits the <code>productId</code> and desired <code>quantity</code>. In [BasketController.cs](file:///d:/E-Commerse/Basket.API/Controllers/BasketController.cs), the `Basket.API` uses <code>CatalogService</code> to make an internal HTTP call to <code>Catalog.API</code> to fetch the true, verified product price and stock from <code>catalog.db</code>.<br><br>
    The price stored in the basket database comes entirely from the catalog database, never from client input. This guarantees that tampering with client-side JavaScript or HTTP payloads cannot manipulate item prices."
  </div>
  <div class="key-takeaway">
    <strong>🔑 Key Takeaways:</strong> Server-authoritative pricing; internal verification with Catalog service.
  </div>
</div>

<!-- SECTION 4 -->
<div class="page-break"></div>
<h2><span class="section-tag">PART 4</span> Payments &amp; Stripe Webhook Lifecycle</h2>

<div class="qa-box">
  <div class="question">Q8: Walk me through the exact payment lifecycle from the moment a user clicks 'Checkout'.</div>
  <div class="analogy-box">
    <strong>💡 Step-by-Step Flow:</strong> This is one of the most important questions in any full-stack interview. Explain it chronologically.
  </div>
  <div class="answer">
    "The payment flow is designed around Stripe's secure two-step <strong>PaymentIntent</strong> architecture:
    <ol>
      <li><strong>Intent Creation:</strong> When the user opens the checkout page, React calls <code>POST /api/payments</code>. The <code>Payments.API</code> calls <code>Basket.API</code> to fetch items, validates any promo discount, computes <code>(Subtotal - Discount + DeliveryFee)</code>, and requests a <code>PaymentIntent</code> from Stripe. Stripe responds with an ID and a secret token called <code>ClientSecret</code>. These are stored in the basket.</li>
      <li><strong>Stripe Elements:</strong> React receives the <code>ClientSecret</code> and initializes the Stripe <code>PaymentElement</code> (credit card inputs). Raw card numbers go directly to Stripe's secure servers, never touching our database.</li>
      <li><strong>Order Reservation:</strong> In the final checkout step, React calls <code>POST /api/orders</code> on <code>Ordering.API</code>. The order is recorded in the database in a <strong>'Pending'</strong> state.</li>
      <li><strong>Card Confirmation:</strong> React calls <code>stripe.confirmPayment()</code>. Stripe charges the card.</li>
      <li><strong>Asynchronous Webhook Fulfillment:</strong> When the charge succeeds, Stripe sends an asynchronous HTTP POST event (<code>payment_intent.succeeded</code>) to our <code>POST /api/payments/webhook</code> endpoint.</li>
      <li><strong>Status Update:</strong> <code>Payments.API</code> verifies the webhook's cryptographic signature, parses the intent ID, and notifies <code>Ordering.API</code> via internal HTTP to update the order status to <strong>'PaymentReceived'</strong>.</li>
      <li><strong>Client Finish:</strong> React clears the cart via <code>clearBasket()</code> and redirects the user to the order confirmation page."
    </ol>
  </div>
  <div class="key-takeaway">
    <strong>🔑 Key Takeaways:</strong> PaymentIntent creation &rarr; Stripe Elements &rarr; Order Pending &rarr; Stripe Confirm &rarr; Webhook Verification &rarr; Order PaymentReceived.
  </div>
</div>

<div class="qa-box">
  <div class="question">Q9: Why use a Stripe Webhook? Why not just mark the order as paid in React right after stripe.confirmPayment() returns success?</div>
  <div class="analogy-box">
    <strong>💡 Real-World Analogy:</strong> If you order a package on Amazon, Amazon doesn't trust your phone screen to confirm delivery. The delivery driver scans the barcode, and the courier's server directly notifies Amazon's warehouse.
  </div>
  <div class="answer">
    "Relying on the browser client to confirm payment is a critical security and reliability flaw:
    <ul>
      <li><strong>Network Drops &amp; Closed Tabs:</strong> If a user's phone battery dies, their internet drops, or they close the tab right after clicking 'Pay', the customer's card has been charged, but the frontend code never gets to notify our database. The customer is charged, but the order remains marked as unpaid.</li>
      <li><strong>Client Tampering:</strong> Anyone with browser DevTools could intercept the frontend network response and send a fake 'Payment Succeeded' message to our API without ever paying.</li>
      <li><strong>Stripe Webhooks guarantee reliability:</strong> Webhooks are server-to-server HTTP calls. If our server is down, Stripe automatically retries delivery with exponential backoff. We verify the signature with our secret key, guaranteeing that only genuine Stripe payments mark orders as paid."
    </ul>
  </div>
  <div class="key-takeaway">
    <strong>🔑 Key Takeaways:</strong> Webhooks prevent customer disconnection bugs and eliminate client-side fraud.
  </div>
</div>

<!-- SECTION 5 -->
<div class="page-break"></div>
<h2><span class="section-tag">PART 5</span> Frontend Architecture: React 19 &amp; RTK Query</h2>

<div class="qa-box">
  <div class="question">Q10: Why did you choose RTK Query over standard useEffect with Axios?</div>
  <div class="analogy-box">
    <strong>💡 Real-World Analogy:</strong> Using Axios with useEffect is like manually washing every dish by hand, drying it, and keeping track of where it is. RTK Query is like an automatic dishwasher with a smart inventory tracker.
  </div>
  <div class="answer">
    "Writing custom data fetching with Axios and <code>useEffect</code> requires manually managing boilerplate: <code>loading</code> state, <code>error</code> state, <code>data</code> state, race conditions, request deduplication, and cache synchronization across components.<br><br>
    <strong>RTK Query</strong> gives us:
    <ol>
      <li><strong>Automatic Request Deduplication:</strong> If three different components on the screen (Navbar badge, Cart Drawer, and Checkout page) all request the basket, RTK Query fires only <em>one</em> network request and shares the cached result.</li>
      <li><strong>Declarative Tag Invalidation:</strong> We define <code>tagTypes: ['Basket']</code>. When the user mutates the cart (e.g. <code>addBasketItem</code> or <code>applyCoupon</code>), RTK Query automatically invalidates the 'Basket' tag. Every component showing cart data automatically re-fetches and updates without manual state synchronization.</li>
      <li><strong>Global Error Handling:</strong> We configured a unified <code>baseQueryWithErrorHandling</code> in [baseApi.ts](file:///d:/E-Commerse/client/src/app/api/baseApi.ts) that catches 400 validation errors, handles 401 unauthenticated redirects, and displays toast notifications automatically."
    </ol>
  </div>
  <div class="key-takeaway">
    <strong>🔑 Key Takeaways:</strong> Request deduplication, tag-based cache invalidation, unified error handling.
  </div>
</div>

<div class="qa-box">
  <div class="question">Q11: Why did you use React Hook Form and Zod together?</div>
  <div class="analogy-box">
    <strong>💡 Core Idea:</strong> React Hook Form provides the engine (fast form inputs without re-rendering the whole page), while Zod provides the rulebook (making sure postal codes, emails, and street addresses follow strict formats).
  </div>
  <div class="answer">
    "In traditional React forms using <code>useState</code>, every single keystroke triggers a full component re-render, which causes sluggish input on large multi-step forms like Checkout.<br><br>
    <strong>React Hook Form</strong> uses uncontrolled components via refs, meaning typing into an input does not re-render the surrounding page.<br><br>
    <strong>Zod</strong> provides TypeScript-first schema declaration. We define our validation rules once in a schema (e.g. required fields, valid email format, zip code length), and hook it up using <code>@hookform/resolvers/zod</code>. The form errors are strongly typed and caught before network requests are dispatched."
  </div>
  <div class="key-takeaway">
    <strong>🔑 Key Takeaways:</strong> Zero unnecessary re-renders; strongly-typed schema validation.
  </div>
</div>

<!-- SECTION 6 -->
<div class="page-break"></div>
<h2><span class="section-tag">PART 6</span> Security, CORS &amp; Authentication</h2>

<div class="qa-box">
  <div class="question">Q12: How does authentication and Role-Based Access Control (RBAC) work in this project?</div>
  <div class="answer">
    "Authentication is managed by <strong>ASP.NET Core Identity</strong> in <code>Identity.API</code>:
    <ul>
      <li><strong>User Store &amp; Passwords:</strong> Passwords are cryptographically salted and hashed using PBKDF2 with HMAC-SHA256.</li>
      <li><strong>Roles:</strong> We seed two default roles: <code>Member</code> (standard shopper) and <code>Admin</code> (store manager).</li>
      <li><strong>Role Protection:</strong> Endpoints like creating new products or uploading inventory in <code>Catalog.API</code> and <code>adminApi.ts</code> are protected with <code>[Authorize(Roles = "Admin")]</code>.</li>
      <li><strong>Frontend Guards:</strong> In the React router, we use a <code>RequireAuth</code> wrapper component. If an unauthenticated user tries to enter <code>/checkout</code> or <code>/admin</code>, they are redirected to <code>/login</code> with the current location saved in state, so they are returned to checkout immediately after logging in."
    </ul>
  </div>
  <div class="key-takeaway">
    <strong>🔑 Key Takeaways:</strong> ASP.NET Identity, PBKDF2 hashing, Role claims (Admin/Member), React route guards.
  </div>
</div>

<div class="qa-box">
  <div class="question">Q13: How did you solve CORS and Cross-Origin Cookies between Vercel and your backend?</div>
  <div class="analogy-box">
    <strong>💡 Core Idea:</strong> The frontend is at crapcart.vercel.app and the backend is on a tunnel domain. Modern browsers block cross-site cookies unless configured with SameSite=None and Secure=Always.
  </div>
  <div class="answer">
    "When deploying the frontend on <strong>Vercel</strong> while the backend runs on a different domain:
    <ol>
      <li><strong>CORS Policy in Gateway:</strong> In [Gateway.API/Program.cs](file:///d:/E-Commerse/Gateway.API/Program.cs), I configured <code>.SetIsOriginAllowed()</code> to dynamically permit requests from <code>localhost</code> and any <code>*.vercel.app</code> domain, enabled <code>.AllowCredentials()</code>, and used <code>.WithExposedHeaders("Pagination")</code>.</li>
      <li><strong>Cookie Configuration:</strong> In <code>Identity.API</code>, I configured the authentication cookie options with <code>SameSite = SameSiteMode.None</code> and <code>Secure = CookieSecurePolicy.Always</code>. This tells the browser that it is safe to transmit authentication cookies across different HTTPS domains."
    </ol>
  </div>
  <div class="key-takeaway">
    <strong>🔑 Key Takeaways:</strong> CORS AllowCredentials, exposed headers, SameSite=None, Secure=Always.
  </div>
</div>

<!-- SECTION 7 -->
<div class="page-break"></div>
<h2><span class="section-tag">PART 7</span> DevOps, Cloudflare Tunnel &amp; Scalability</h2>

<div class="qa-box">
  <div class="question">Q14: What is Cloudflare Tunnel, and why did you use it?</div>
  <div class="analogy-box">
    <strong>💡 Core Idea:</strong> It creates a secure outbound bridge from your PC to the public internet so remote users or live Vercel sites can access your local backend.
  </div>
  <div class="answer">
    "Normally, if your backend runs on <code>localhost:7000</code>, a deployed website like <code>crapcart.vercel.app</code> cannot reach it. Traditional solutions require port-forwarding on your home router and having a public static IP, which is a major security risk.<br><br>
    <strong>Cloudflare Tunnel (<code>cloudflared.exe</code>)</strong> creates an encrypted, outbound-only connection to Cloudflare's edge network. Cloudflare assigns a public HTTPS URL (like <code>https://&lt;subdomain&gt;.trycloudflare.com</code>) that securely forwards traffic to <code>https://localhost:7000</code>. This allowed me to demo the live Vercel site publicly without modifying firewall rules or exposing open ports."
  </div>
  <div class="key-takeaway">
    <strong>🔑 Key Takeaways:</strong> Secure outbound tunnel, no port forwarding needed, public HTTPS bridge to localhost.
  </div>
</div>

<div class="qa-box">
  <div class="question">Q15: If this application had to scale to 100,000 concurrent users, what would you change?</div>
  <div class="analogy-box">
    <strong>💡 Core Idea:</strong> Show the interviewer that you understand enterprise scaling, bottlenecks, and cloud infrastructure.
  </div>
  <div class="answer">
    "I would implement four key architectural enhancements:
    <ol>
      <li><strong>Migrate Databases to PostgreSQL / SQL Server:</strong> SQLite is single-writer file-based. I would migrate to managed PostgreSQL (e.g. AWS RDS or Azure SQL) with read replicas and connection pooling (PgBouncer).</li>
      <li><strong>Distributed Caching with Redis:</strong> Move shopping carts from SQLite to a Redis cluster. Carts are ephemeral, key-value data with TTLs. In-memory Redis operations would handle millions of cart reads/writes with sub-millisecond latency.</li>
      <li><strong>Asynchronous Message Bus (RabbitMQ / Kafka):</strong> Replace synchronous inter-service HTTP calls with an event-driven architecture using <strong>RabbitMQ</strong> or <strong>Apache Kafka</strong>. For instance, when a payment succeeds, `Payments.API` publishes an `OrderPaidEvent`. `Ordering.API` and an `EmailNotificationService` consume that event asynchronously without coupling.</li>
      <li><strong>Container Orchestration (Kubernetes / ECS):</strong> Deploy our Docker containers on Kubernetes with Horizontal Pod Autoscalers (HPA) to scale pods based on CPU and request queue depth."
    </ol>
  </div>
  <div class="key-takeaway">
    <strong>🔑 Key Takeaways:</strong> PostgreSQL read replicas, Redis for carts, RabbitMQ/Kafka for events, Kubernetes for autoscaling.
  </div>
</div>

<div class="qa-box">
  <div class="question">Q16: What was the most difficult bug or technical challenge you faced, and how did you resolve it?</div>
  <div class="answer">
    "The most challenging problem was <strong>preventing payment discrepancy and race conditions between the frontend and backend during checkout</strong>.<br><br>
    Originally, the frontend was attempting to create the order and mark it as paid in the same client request after Stripe confirmed the card. However, if a user experienced high latency or refreshed their page during the Stripe modal transition, the card would be charged by Stripe, but the order in our database was never created.<br><br>
    <strong>My Solution:</strong> I redesigned the architecture into a multi-phase flow:
    <ol>
      <li>The order is pre-created in our database in an initial <code>Pending</code> state, bound to the Stripe <code>PaymentIntentId</code>.</li>
      <li>The client simply triggers Stripe's card confirmation.</li>
      <li>The final transition to <code>PaymentReceived</code> is delegated exclusively to the asynchronous Stripe Webhook listener.</li>
    </ol>
    This decoupled payment confirmation from the user's browser, eliminating race conditions and ensuring 100% order accuracy even if the user drops offline."
  </div>
  <div class="key-takeaway">
    <strong>🔑 Key Takeaways:</strong> Split order creation from payment confirmation; use webhooks as the single source of truth.
  </div>
</div>

</body>
</html>
"@

# Write formatted Word HTML document (.doc)
[System.IO.File]::WriteAllText($docHtmlPath, $wordHtml, [System.Text.Encoding]::UTF8)
Write-Host "Created formatted Word document: $docHtmlPath" -ForegroundColor Green

# Now create genuine OpenXML .docx file
$tempDocxDir = Join-Path $env:TEMP "crapcart_docx_build"
if (Test-Path $tempDocxDir) { Remove-Item -Recurse -Force $tempDocxDir }
$wordDir = Join-Path $tempDocxDir "word"
$relsDir = Join-Path $tempDocxDir "_rels"
$wordRelsDir = Join-Path $wordDir "_rels"
New-Item -ItemType Directory -Path $wordRelsDir -Force | Out-Null
New-Item -ItemType Directory -Path $relsDir -Force | Out-Null

$contentTypesXml = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
  <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
  <Default Extension="xml" ContentType="application/xml"/>
  <Override PartName="/word/document.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.document.main+xml"/>
  <Override PartName="/word/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.styles+xml"/>
</Types>'

$relsXml = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
  <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="word/document.xml"/>
</Relationships>'

$wordRelsXml = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
  <Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/>
</Relationships>'

$stylesXml = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<w:styles xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main">
  <w:docDefaults>
    <w:rPrDefault>
      <w:rPr>
        <w:rFonts w:ascii="Calibri" w:hAnsi="Calibri" w:cs="Calibri"/>
        <w:sz w:val="22"/>
        <w:color w:val="1E293B"/>
      </w:rPr>
    </w:rPrDefault>
  </w:docDefaults>
  <w:style w:type="paragraph" w:styleId="Heading1">
    <w:name w:val="heading 1"/>
    <w:rPr>
      <w:b/>
      <w:sz w:val="32"/>
      <w:color w:val="0F172A"/>
    </w:rPr>
  </w:style>
  <w:style w:type="paragraph" w:styleId="Heading2">
    <w:name w:val="heading 2"/>
    <w:rPr>
      <w:b/>
      <w:sz w:val="26"/>
      <w:color w:val="0284C7"/>
    </w:rPr>
  </w:style>
</w:styles>'

# Simple clean document.xml generator that converts key Q&As
$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>')
[void]$sb.AppendLine('<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main">')
[void]$sb.AppendLine('<w:body>')

# Helper function to add paragraph
function Add-WordP([string]$text, [string]$style = "", [bool]$isBold = $false, [string]$color = "1E293B", [int]$size = 22) {
    [void]$sb.Append('<w:p>')
    if ($style -ne "") {
        [void]$sb.Append("<w:pPr><w:pStyle w:val=""$style""/></w:pPr>")
    }
    [void]$sb.Append('<w:r><w:rPr>')
    if ($isBold) { [void]$sb.Append('<w:b/>') }
    if ($color -ne "") { [void]$sb.Append("<w:color w:val=""$color""/>") }
    if ($size -gt 0) { [void]$sb.Append("<w:sz w:val=""$size""/>") }
    [void]$sb.Append('</w:rPr>')
    # XML Escape
    $escaped = [System.Security.SecurityElement]::Escape($text)
    [void]$sb.Append("<w:t>$escaped</w:t>")
    [void]$sb.Append('</w:r></w:p>')
}

function Add-WordQA([string]$qNum, [string]$qText, [string]$analogy, [string]$ansText, [string]$takeaway) {
    Add-WordP "${qNum}: $qText" "" $true "0284C7" 24
    if ($analogy -ne "") {
        Add-WordP "Core Idea / Analogy: $analogy" "" $false "166534" 20
    }
    Add-WordP "Answer: $ansText" "" $false "334155" 22
    if ($takeaway -ne "") {
        Add-WordP "Key Takeaway: $takeaway" "" $true "92400E" 20
    }
    Add-WordP "--------------------------------------------------------------------------------" "" $false "CBD5E1" 18
}

# Add Header
Add-WordP "CrapCart E-Commerce Platform" "Heading1" $true "0F172A" 36
Add-WordP "Complete Technical Interview Question & Answer Playbook" "" $false "64748B" 24
Add-WordP "Author: Jeeva J | Full Stack .NET 10 & React 19 Developer" "" $true "0284C7" 22
Add-WordP "================================================================================" "" $false "0F172A" 20

# Section 1
Add-WordP "PART 1: Overview & High-Level Architecture" "Heading2" $true "0284C7" 28

Add-WordQA "Q1" "Can you give me a brief overview of this project? What does it do, and what is the tech stack?" `
    "A crisp 1-minute elevator pitch covering business domain, microservices architecture, and key tools." `
    "CrapCart is a full-stack, distributed e-commerce platform built with ASP.NET Core (.NET 10) and React 19 with TypeScript. It is decoupled into 5 microservices: Catalog.API (products, filters, Cloudinary uploads), Basket.API (carts, promo codes), Identity.API (auth, roles, addresses), Ordering.API (order history and snapshotting), and Payments.API (Stripe PaymentIntents and webhooks). All client traffic is routed through a unified YARP API Gateway on port 7000. On the frontend, it uses Material UI, Redux Toolkit Query for automated caching, and React Hook Form with Zod validation." `
    "Mention .NET 10, React 19, 5 microservices, YARP Gateway, and Stripe."

Add-WordQA "Q2" "Why did you choose a Microservices architecture instead of a Monolith?" `
    "In a department store, if one checkout counter has an issue, shoppers can still browse and fill their carts. In a monolith, one failure crashes the entire store." `
    "I chose microservices for independent scalability and fault isolation. Browsing products and adding to cart happens 50 to 100 times more frequently than checkout or user registration. Decoupling them allows us to independently scale the Catalog and Basket services. Furthermore, if the payment provider is experiencing latency, customers can still freely browse products and build their carts without interruption." `
    "Independent scaling, fault isolation, and decoupled development."

Add-WordQA "Q3" "What is YARP, and what role does it play as an API Gateway?" `
    "YARP acts as a hotel front-desk concierge. Guests never walk directly into the kitchen; they ask the receptionist, who routes requests internally." `
    "YARP stands for Yet Another Reverse Proxy by Microsoft. In Gateway.API (port 7000), it acts as a single point of ingress. The React client only talks to https://localhost:7000/api. YARP matches path routes (/api/products, /api/basket, etc.) and proxies them to the right microservice. It centralizes CORS policies, exposes the custom Pagination header, and shields internal microservice ports from public exposure." `
    "Single entry point, path routing, centralized CORS, and protected internal ports."

# Section 2
Add-WordP "PART 2: Databases & Entity Framework Core" "Heading2" $true "0284C7" 28

Add-WordQA "Q4" "What is the Database-per-Service pattern, and why did you use it?" `
    "Each service has its own private database file (catalog.db, basket.db, identity.db, ordering.db). Direct cross-database access is prohibited." `
    "Database-per-Service prevents tight data coupling. If all services shared one database, any change to a catalog table could break orders or baskets. By keeping databases isolated, each service can evolve its schema independently via EF Core Code-First migrations and even change database technology in the future without impacting other services." `
    "Zero database coupling, schema isolation, and independent data model evolution."

Add-WordQA "Q5" "Without cross-database joins, how do you handle orders and pricing accurately?" `
    "Supermarket receipts print the exact price you paid today ($10). They do not store a live link to the shelf price, which might change tomorrow." `
    "We use Data Snapshotting. When an order is created in Ordering.API, we do not store a foreign key to the catalog product table. Instead, we take a snapshot of the product title, image, and price at that exact second into an OrderItem entity. If the catalog price changes later, historical orders remain financially accurate. For real-time reads, services use typed HTTP clients via IHttpClientFactory." `
    "Data snapshotting for historical order integrity; Typed HTTP clients for real-time reads."

# Section 3
Add-WordP "PART 3: Shopping Cart & Guest State" "Heading2" $true "0284C7" 28

Add-WordQA "Q6" "How does the shopping cart work for guest users before they log in?" `
    "Taking a numbered shopping cart at a supermarket without showing ID. The cart is linked to your checkout later." `
    "In catalogApi.ts, getBasketId() checks localStorage and cookies for a basketId. If absent, it creates a UUID using crypto.randomUUID() and stores it in cookies with a 7-day expiration. Every basket request includes this basketId. When an anonymous user leaves and returns, their cart is retained. When they log in and checkout, that same basketId is linked to their order." `
    "Persistent UUID cookie, seamless transition from guest shopper to authenticated customer."

Add-WordQA "Q7" "How do you prevent users from tampering with item prices in the basket?" `
    "Never trust client-side prices. The frontend only sends the product ID and quantity." `
    "When adding an item, the client sends only the productId and quantity. The Basket.API calls Catalog.API via CatalogService to fetch the genuine price and stock from catalog.db. The price stored in the basket database comes entirely from the server, preventing any client-side price tampering." `
    "Server-authoritative pricing via internal service verification."

# Section 4
Add-WordP "PART 4: Payments & Stripe Webhook Lifecycle" "Heading2" $true "0284C7" 28

Add-WordQA "Q8" "Walk me through the exact payment lifecycle from checkout click to completion." `
    "Explain chronologically: Intent Creation -> Stripe Elements -> Order Pending -> Stripe Confirm -> Webhook Succeeded -> Order PaymentReceived." `
    "1) On checkout load, React calls POST /api/payments. Payments.API fetches the basket, calculates total (subtotal - discount + delivery fee), and creates a Stripe PaymentIntent, saving ClientSecret in the basket. 2) React uses ClientSecret to render Stripe Elements credit card UI. 3) On payment submit, React calls Ordering.API to create the order in Pending status. 4) React calls stripe.confirmPayment() to charge the card. 5) Stripe fires an asynchronous webhook (payment_intent.succeeded) to Payments.API. 6) Payments.API verifies the HMAC signature and tells Ordering.API to mark the order as PaymentReceived. 7) React clears the cart and shows order confirmation." `
    "Two-step PaymentIntent flow with asynchronous webhook fulfillment."

Add-WordQA "Q9" "Why use Stripe Webhooks instead of trusting the frontend confirmation?" `
    "If your laptop dies right after bank verification, the frontend callback never fires, but the card was charged. Webhooks notify server-to-server." `
    "Relying on the browser client is insecure and fragile. If a user loses internet connectivity, closes the tab, or crashes right after payment, the frontend callback never fires, leaving the order stuck as unpaid even though the customer was charged. Also, malicious users could forge frontend success responses. Stripe Webhooks are server-to-server, automatically retry on failures, and verify cryptographic signatures using EventUtility.ConstructEvent." `
    "Guarantees order completion even if the user drops offline; prevents client-side fraud."

# Section 5
Add-WordP "PART 5: Frontend Architecture (React 19 & RTK Query)" "Heading2" $true "0284C7" 28

Add-WordQA "Q10" "Why choose Redux Toolkit Query (RTK Query) over standard useEffect with Axios?" `
    "Axios with useEffect requires manual loading, error, and caching management. RTK Query is an automated data cache with tag tracking." `
    "RTK Query eliminates manual data-fetching boilerplate. It provides: 1) Automatic Request Deduplication: multiple components requesting the basket trigger only one network call. 2) Tag Invalidation: tagging endpoints with 'Basket' means any add/remove mutation automatically triggers an immediate background refresh of all basket UI. 3) Global Error Handling: centralized error handling for 400 validation, 401 unauthorized, and toast notifications." `
    "Request deduplication, tag-based cache invalidation, and normalized error handling."

Add-WordQA "Q11" "Why pair React Hook Form with Zod?" `
    "React Hook Form provides high performance (no keystroke re-renders), while Zod provides strict type-safe validation schemas." `
    "Traditional React forms using useState re-render the entire component on every keystroke, which causes lag in complex forms. React Hook Form uses uncontrolled inputs via refs for zero-re-render performance. Zod allows us to declare validation rules (emails, postal codes, required fields) in a clean schema, enforcing type safety before API calls are made." `
    "Uncontrolled input performance with strict TypeScript-first schema validation."

# Section 6
Add-WordP "PART 6: Security, Deployment & Scalability" "Heading2" $true "0284C7" 28

Add-WordQA "Q12" "How did you configure CORS and cross-domain cookies between Vercel and backend?" `
    "Browsers block cross-origin cookies unless SameSite=None and Secure=Always are explicitly configured." `
    "The frontend is deployed on crapcart.vercel.app and the backend is on a tunnel domain. In Gateway.API, I configured a CORS policy allowing localhost and *.vercel.app with AllowCredentials and exposed Pagination headers. In Identity.API, authentication cookies are configured with SameSite = None and Secure = Always, allowing modern browsers to securely transmit auth cookies across domains over HTTPS." `
    "AllowCredentials, exposed headers, SameSite=None, and Secure=Always cookies."

Add-WordQA "Q13" "What is Cloudflare Tunnel and why did you use it?" `
    "Creates a secure outbound bridge from localhost to the public web without port forwarding." `
    "Cloudflare Tunnel (cloudflared.exe) establishes an encrypted outbound tunnel from Gateway.API (:7000) to Cloudflare edge servers. It assigns a public HTTPS URL that allows our live Vercel frontend to communicate with our local microservices without needing a static public IP or opening ports on our home router." `
    "Zero-risk public HTTPS bridge to local development servers."

Add-WordQA "Q14" "How would you scale this platform to 100,000 concurrent users?" `
    "Address the database, cache, messaging, and orchestration bottlenecks." `
    "1) Database: Migrate from SQLite to PostgreSQL with read replicas and connection pooling via PgBouncer. 2) Caching: Implement Redis clusters for Basket.API to store active carts in-memory with sub-millisecond latency. 3) Event Bus: Replace synchronous HTTP with RabbitMQ or Apache Kafka for asynchronous publish-subscribe order events. 4) Container Orchestration: Deploy Docker containers on Kubernetes with Horizontal Pod Autoscaling (HPA)." `
    "PostgreSQL read replicas, Redis in-memory carts, RabbitMQ/Kafka event messaging, and Kubernetes."

Add-WordQA "Q15" "What was your most challenging technical challenge and how did you solve it?" `
    "Preventing checkout race conditions between the browser, backend, and Stripe." `
    "Handling payment confirmation entirely on the frontend caused race conditions: if a user refreshed during bank redirection, their card was charged but the order was never recorded. I solved this by pre-creating orders in a Pending status bound to the Stripe PaymentIntentId, and delegating the final PaymentReceived transition strictly to the cryptographically verified Stripe Webhook listener. This decoupled payment confirmation from the user browser." `
    "Decoupled order creation from payment confirmation via asynchronous webhook listeners."

[void]$sb.AppendLine('</w:body>')
[void]$sb.AppendLine('</w:document>')

# Write document.xml and styles.xml
[System.IO.File]::WriteAllText((Join-Path $tempDocxDir "[Content_Types].xml"), $contentTypesXml, [System.Text.Encoding]::UTF8)
[System.IO.File]::WriteAllText((Join-Path $relsDir ".rels"), $relsXml, [System.Text.Encoding]::UTF8)
[System.IO.File]::WriteAllText((Join-Path $wordRelsDir "document.xml.rels"), $wordRelsXml, [System.Text.Encoding]::UTF8)
[System.IO.File]::WriteAllText((Join-Path $wordDir "styles.xml"), $stylesXml, [System.Text.Encoding]::UTF8)
[System.IO.File]::WriteAllText((Join-Path $wordDir "document.xml"), $sb.ToString(), [System.Text.Encoding]::UTF8)

# Compress to .docx
if (Test-Path $docxPath) { Remove-Item -Force $docxPath }
Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::CreateFromDirectory($tempDocxDir, $docxPath)
Write-Host "Created genuine OpenXML Word document (.docx): $docxPath" -ForegroundColor Green
