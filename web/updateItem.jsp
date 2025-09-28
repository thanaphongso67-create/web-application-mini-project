<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Order Household Item</title>

  <!-- Bootstrap 5 -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <!-- Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet" />

  <!-- Custom CSS (optional) -->
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css" />
</head>
<body class="bg-light">

  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg bg-white border-bottom sticky-top">
    <div class="container">
      <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/index.jsp">
        <i class="bi bi-house-door-fill"></i> OrderApp
      </a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#nav">
        <span class="navbar-toggler-icon"></span>
      </button>

      <div id="nav" class="collapse navbar-collapse">
        <ul class="navbar-nav ms-auto gap-lg-3">
          <li class="nav-item"><a class="nav-link active" href="#">Home</a></li>
          <li class="nav-item"><a class="nav-link" href="#">Orders</a></li>
          <li class="nav-item"><a class="nav-link" href="#">About</a></li>
          <li class="nav-item"><a class="nav-link" href="#">Contact</a></li>
        </ul>
        <a class="btn btn-primary ms-lg-3">New Order</a>
      </div>
    </div>
  </nav>

  <!-- Hero Section -->
  <section class="py-5 bg-white border-bottom">
    <div class="container">
      <div class="row align-items-center g-4">
        <div class="col-lg-6">
          <h1 class="display-5 fw-bold mb-3">Order Household Item</h1>
          <p class="text-secondary lead mb-4">
            Create and manage your household item orders quickly and beautifully.
          </p>
          <div class="d-flex gap-3">
            <a class="btn btn-primary btn-lg"><i class="bi bi-cart-plus"></i> Place New Order</a>
            <a class="btn btn-outline-secondary btn-lg"><i class="bi bi-list-ul"></i> View Orders</a>
          </div>
        </div>
        <div class="col-lg-6 text-center">
          <!-- ใช้รูปที่คุณอัปโหลด -->
          <img src="${pageContext.request.contextPath}/img/3d-vector-illustration-render-orange-260nw-2644755973.webp"
               class="img-fluid rounded-4 shadow-sm" alt="Hero Image" />
        </div>
      </div>
    </div>
  </section>

  <!-- Form Section -->
  <section class="py-5">
    <div class="container">
      <div class="card shadow-sm border-0">
        <div class="card-body p-4 p-lg-5">
          <h2 class="h4 fw-bold mb-4">Fill Order Details</h2>

          <form action="${pageContext.request.contextPath}/AddNewItemServlet" method="post" class="row g-3">
            <div class="col-md-6">
              <label class="form-label">Item Name</label>
              <input type="text" name="itemName" value="Dish Sponge" class="form-control" required />
            </div>

            <div class="col-md-6">
              <label class="form-label">Category</label>
              <select name="category" class="form-select">
                <option value="Cleaning" selected>Cleaning</option>
                <option value="Kitchen">Kitchen</option>
                <option value="Bathroom">Bathroom</option>
                <option value="Office">Office</option>
                <option value="Other">Other</option>
              </select>
            </div>

            <div class="col-12">
              <label class="form-label d-block">Options / Features</label>
              <div class="d-flex flex-wrap gap-3">
                <div class="form-check">
                  <input class="form-check-input" id="eco" type="checkbox" name="features" value="Eco-friendly" checked />
                  <label class="form-check-label" for="eco">Eco-friendly</label>
                </div>
                <div class="form-check">
                  <input class="form-check-input" id="reusable" type="checkbox" name="features" value="Reusable" />
                  <label class="form-check-label" for="reusable">Reusable</label>
                </div>
                <div class="form-check">
                  <input class="form-check-input" id="disp" type="checkbox" name="features" value="Disposable" />
                  <label class="form-check-label" for="disp">Disposable</label>
                </div>
                <div class="form-check">
                  <input class="form-check-input" id="frag" type="checkbox" name="features" value="Fragrance-free" />
                  <label class="form-check-label" for="frag">Fragrance-free</label>
                </div>
              </div>
            </div>

            <div class="col-md-6">
              <label class="form-label d-block">Size</label>
              <div class="d-flex flex-wrap gap-3">
                <div class="form-check">
                  <input class="form-check-input" id="s" type="radio" name="size" value="Small" />
                  <label class="form-check-label" for="s">Small</label>
                </div>
                <div class="form-check">
                  <input class="form-check-input" id="m" type="radio" name="size" value="Medium" checked />
                  <label class="form-check-label" for="m">Medium</label>
                </div>
                <div class="form-check">
                  <input class="form-check-input" id="l" type="radio" name="size" value="Large" />
                  <label class="form-check-label" for="l">Large</label>
                </div>
              </div>
            </div>

            <div class="col-md-3">
              <label class="form-label">Quantity</label>
              <input type="number" name="quantity" value="1" min="1" class="form-control" required />
            </div>

            <div class="col-md-3">
              <label class="form-label">Unit Price</label>
              <div class="input-group">
                <span class="input-group-text">฿</span>
                <input type="number" name="unitPrice" value="39" min="0" step="0.01" class="form-control" required />
              </div>
            </div>

            <div class="col-12 pt-2">
              <button type="submit" class="btn btn-primary btn-lg">
                <i class="bi bi-cart-check"></i> Place Order
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>
  </section>

  <!-- Footer -->
  <footer class="py-4 text-center text-secondary border-top bg-white">
    <div class="container">
      <small>© 2025 OrderApp. All rights reserved.</small>
    </div>
  </footer>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
