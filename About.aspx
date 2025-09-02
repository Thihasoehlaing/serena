<%@ Page Language="C#" MasterPageFile="~/MasterPages/Site.master"
    AutoEventWireup="true" CodeFile="About.aspx.cs"
    Inherits="serena.Site.AboutPage" %>

<asp:Content ID="t" ContentPlaceHolderID="TitleContent" runat="server">About</asp:Content>

<asp:Content ID="head" ContentPlaceHolderID="HeadContent" runat="server">
  <style>
    
  </style>
</asp:Content>

<asp:Content ID="m" ContentPlaceHolderID="MainContent" runat="server">

  <!-- HERO -->
  <section class="about-hero mt-4 text-light rounded-4 p-5 mb-5 position-relative overflow-hidden shadow-sm">
    <div class="row align-items-center">
      <div class="col-lg-7">
        <h1 class="display-5 fw-bold mb-3">Souvenir Sanctuary</h1>
        <p class="lead mb-4 opacity-90">
          Thoughtful gifts, curated keepsakes, and artisanal pieces designed to make moments last.
        </p>
        <div class="d-flex gap-2">
          <a class="btn btn-secondary btn-lg" href="~/Catalog.aspx" runat="server">
            <i class="fa-solid fa-store me-1"></i> Shop Now
          </a>
          <a class="btn btn-outline-light btn-lg" href="~/Contact.aspx" runat="server">
            <i class="fa-solid fa-envelope me-1"></i> Contact Us
          </a>
        </div>
      </div>
      <div class="col-lg-5 text-center d-none d-lg-block">
        <i class="fa-solid fa-gift fa-8x text-white opacity-50"></i>
      </div>
    </div>
    <div class="bg-shape1"></div><div class="bg-shape2"></div>
  </section>

  <!-- STATS -->
  <section class="mb-5">
    <div class="row g-3">
      <div class="col-6 col-lg-3">
        <div class="stat p-4 text-center text-light">
          <div class="h2 mb-1"><asp:Literal ID="litStatProducts" runat="server" /></div>
          <div class="small text-secondary">Products Available</div>
        </div>
      </div>
      <div class="col-6 col-lg-3">
        <div class="stat p-4 text-center text-light">
          <div class="h2 mb-1"><asp:Literal ID="litStatCategories" runat="server" /></div>
          <div class="small text-secondary">Curated Categories</div>
        </div>
      </div>
      <div class="col-6 col-lg-3">
        <div class="stat p-4 text-center text-light">
          <div class="h2 mb-1"><asp:Literal ID="litStatPayments" runat="server" /></div>
          <div class="small text-secondary">Payment Options</div>
        </div>
      </div>
      <div class="col-6 col-lg-3">
        <div class="stat p-4 text-center text-light">
          <div class="h2 mb-1">99%+</div>
          <div class="small text-secondary">Happy Feedback</div>
        </div>
      </div>
    </div>
  </section>

  <!-- OUR STORY -->
  <section class="mb-5">
    <div class="row align-items-center g-4">
      <div class="col-lg-6">
        <h2 class="section-title h3 mb-3">Our Story</h2>
        <p class="text-muted">
          We started with a simple idea: make meaningful gifting effortless. From handcrafted items
          to modern keepsakes, every product is selected for quality, charm, and the story it carries.
        </p>
        <p class="text-muted">
          Whether you're celebrating milestones or collecting memories, Serena is your sanctuary for souvenirs.
        </p>
      </div>
      <div class="col-lg-6">
        <div class="ratio ratio-16x9 rounded-4 overflow-hidden shadow-sm">
          <img src="Assets/images/artisan.jpg" alt="Artisan workspace"
               style="object-fit:cover;">
        </div>
      </div>
    </div>
  </section>

  <!-- WHAT WE STAND FOR -->
  <section class="mb-5">
    <h2 class="section-title h3 mb-4">What We Stand For</h2>
    <div class="row g-3">
      <div class="col-md-6 col-lg-3">
        <div class="card value-card h-100 shadow-sm">
          <div class="card-body">
            <div class="icon-badge mb-3"><i class="fa-solid fa-star"></i></div>
            <h3 class="h6">Quality First</h3>
            <p class="text-muted small mb-0">Carefully curated items built to last and be loved.</p>
          </div>
        </div>
      </div>
      <div class="col-md-6 col-lg-3">
        <div class="card value-card h-100 shadow-sm">
          <div class="card-body">
            <div class="icon-badge mb-3"><i class="fa-solid fa-hands-asl-interpreting"></i></div>
            <h3 class="h6">Craft & Care</h3>
            <p class="text-muted small mb-0">We champion makers and the stories behind their craft.</p>
          </div>
        </div>
      </div>
      <div class="col-md-6 col-lg-3">
        <div class="card value-card h-100 shadow-sm">
          <div class="card-body">
            <div class="icon-badge mb-3"><i class="fa-solid fa-leaf"></i></div>
            <h3 class="h6">Thoughtful Choices</h3>
            <p class="text-muted small mb-0">Sensible sourcing and packaging wherever possible.</p>
          </div>
        </div>
      </div>
      <div class="col-md-6 col-lg-3">
        <div class="card value-card h-100 shadow-sm">
          <div class="card-body">
            <div class="icon-badge mb-3"><i class="fa-solid fa-heart"></i></div>
            <h3 class="h6">Customer Love</h3>
            <p class="text-muted small mb-0">Friendly support and easy returns for peace of mind.</p>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- HOW IT WORKS -->
  <section class="mb-5">
    <h2 class="section-title h3 mb-4">How It Works</h2>
    <div class="row g-3">
      <div class="col-md-6 col-lg-3">
        <div class="p-3 border rounded-3 step h-100">
          <div class="num mb-2">1</div>
          <h3 class="h6">Browse</h3>
          <p class="text-muted small mb-0">Explore categories and discover the perfect piece.</p>
        </div>
      </div>
      <div class="col-md-6 col-lg-3">
        <div class="p-3 border rounded-3 step h-100">
          <div class="num mb-2">2</div>
          <h3 class="h6">Add to Cart</h3>
          <p class="text-muted small mb-0">Guests welcome — we’ll ask you to sign in at checkout.</p>
        </div>
      </div>
      <div class="col-md-6 col-lg-3">
        <div class="p-3 border rounded-3 step h-100">
          <div class="num mb-2">3</div>
          <h3 class="h6">Secure Checkout</h3>
          <p class="text-muted small mb-0">Bank, Card, or Cash on Delivery — you choose.</p>
        </div>
      </div>
      <div class="col-md-6 col-lg-3">
        <div class="p-3 border rounded-3 step h-100">
          <div class="num mb-2">4</div>
          <h3 class="h6">Delivered</h3>
          <p class="text-muted small mb-0">Packaged with care and shipped to your door.</p>
        </div>
      </div>
    </div>
  </section>

  <!-- CTA -->
  <section class="mb-2">
    <div class="card shadow-sm border-0">
      <div class="card-body p-4 p-lg-5 d-flex flex-column flex-lg-row align-items-center justify-content-between">
        <div class="mb-3 mb-lg-0">
          <h3 class="h5 mb-1">Ready to find your next keepsake?</h3>
          <div class="text-muted">Browse our catalog or reach out — we’re happy to help.</div>
        </div>
        <div class="d-flex gap-2">
          <a class="btn btn-secondary btn-lg" href="~/Catalog.aspx" runat="server"><i class="fa-solid fa-store me-1"></i> Explore Catalog</a>
          <a class="btn btn-outline-secondary btn-lg" href="~/Contact.aspx" runat="server"><i class="fa-solid fa-message me-1"></i> Contact</a>
        </div>
      </div>
    </div>
  </section>

</asp:Content>
