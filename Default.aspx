<%@ Page Language="C#" MasterPageFile="~/MasterPages/Site.master"
    AutoEventWireup="true" CodeFile="Default.aspx.cs"
    Inherits="serena.Site.HomePage" %>

<asp:Content ID="t" ContentPlaceHolderID="TitleContent" runat="server">Home</asp:Content>

<asp:Content ID="m" ContentPlaceHolderID="MainContent" runat="server">

  <!-- HERO: full-width carousel, caption on the right -->
  <div class="full-bleed">
    <div id="homeHero" class="carousel slide mb-5" data-bs-ride="carousel" data-bs-interval="4000">

      <div class="carousel-inner">
        <div class="carousel-item active">
          <img src="Assets/images/sliders/1.png" class="d-block w-100" alt="Handcrafted gifts and keepsakes">
          <div class="carousel-caption caption-right d-none d-md-block">
            <div class="caption-box">
              <h5 class="fw-bold mb-2">Handcrafted Gifts</h5>
              <p class="mb-3">Curated pieces to make moments last.</p>
              <a class="btn btn-secondary btn-lg" href="~/Catalog.aspx" runat="server">
                <i class="fa-solid fa-store me-1"></i> Shop Now
              </a>
            </div>
          </div>
        </div>

        <div class="carousel-item">
          <img src="Assets/images/sliders/2.png" class="d-block w-100" alt="Curated souvenirs for every story">
          <div class="carousel-caption caption-right d-none d-md-block">
            <div class="caption-box">
              <h5 class="fw-bold mb-2">Souvenirs With Stories</h5>
              <p class="mb-3">Find the perfect token of your journey.</p>
              <a class="btn btn-secondary btn-lg" href="~/Catalog.aspx" runat="server">
                <i class="fa-solid fa-store me-1"></i> Shop Now
              </a>
            </div>
          </div>
        </div>

        <div class="carousel-item">
          <img src="Assets/images/sliders/3.png" class="d-block w-100" alt="Thoughtful gifts for loved ones">
          <div class="carousel-caption caption-right d-none d-md-block">
            <div class="caption-box">
              <h5 class="fw-bold mb-2">Thoughtful &amp; Timeless</h5>
              <p class="mb-3">Gifts they’ll keep—memories they’ll cherish.</p>
              <a class="btn btn-secondary btn-lg" href="~/Catalog.aspx" runat="server">
                <i class="fa-solid fa-store me-1"></i> Shop Now
              </a>
            </div>
          </div>
        </div>
      </div>

      
    </div>
  </div>

  <!-- NEW ARRIVALS -->
  <section class="mb-5">
    <div class="d-flex align-items-baseline justify-content-between mb-3">
      <h2 class="h4 mb-0 text-light">New Arrivals</h2>
      <a class="btn btn-outline-secondary btn-sm" href="~/Catalog.aspx?sort=name_desc" runat="server">
        View more <i class="fa-solid fa-arrow-right ms-1"></i>
      </a>
    </div>
    <asp:Literal ID="litNew" runat="server"></asp:Literal>
  </section>

    <hr />

  <!-- TOP PICKS -->
  <section class="mb-5">
    <div class="d-flex align-items-baseline justify-content-between mb-3">
      <h2 class="h4 mb-0 text-light">Top Picks</h2>
      <a class="btn btn-outline-secondary btn-sm" href="~/Catalog.aspx" runat="server">
        Explore <i class="fa-solid fa-arrow-right ms-1"></i>
      </a>
    </div>
    <asp:Literal ID="litTop" runat="server"></asp:Literal>
  </section>

   <hr />

  <!-- ABOUT -->
  <section class="mb-5 text-light">
    <div class="row g-4 align-items-center">
      <div class="col-lg-6">
        <h2 class="h3 mb-3">About Serena</h2>
        <p class="mb-3">
          Serena is an online boutique for thoughtfully curated souvenirs and gifts.
          From minimalist keepsakes to artisanal pieces, every item is selected to help
          celebrate moments and memories.
        </p>
        <ul class="list-unstyled mb-0">
          <li class="mb-2"><i class="fa-solid fa-check me-2"></i>Quality products from trusted makers</li>
          <li class="mb-2"><i class="fa-solid fa-check me-2"></i>Fast shipping &amp; secure checkout</li>
          <li class="mb-2"><i class="fa-solid fa-check me-2"></i>Friendly support for every order</li>
        </ul>
      </div>
      <div class="col-lg-6">
        <div class="card border-0 shadow-sm">
          <div class="ratio ratio-16x9">
            <img src="Assets/images/about.png" class="w-100 h-100" style="object-fit:cover;" alt="About Serena">
          </div>
        </div>
      </div>
    </div>
  </section>


</asp:Content>
