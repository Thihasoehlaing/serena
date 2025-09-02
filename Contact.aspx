<%@ Page Language="C#" MasterPageFile="~/MasterPages/Site.master"
    AutoEventWireup="true" CodeFile="Contact.aspx.cs"
    Inherits="serena.Site.ContactPage" %>

<asp:Content ID="t" ContentPlaceHolderID="TitleContent" runat="server">Contact</asp:Content>

<asp:Content ID="m" ContentPlaceHolderID="MainContent" runat="server">

  <!-- HERO -->
  <section class="contact-hero mt-4 text-light rounded-4 p-5 mb-5 position-relative overflow-hidden shadow-sm">
    <div class="row align-items-center">
      <div class="col-lg-7">
        <h1 class="display-6 fw-bold mb-2">We’d love to hear from you</h1>
        <p class="lead opacity-90">Questions, feedback, or special requests — reach out anytime.</p>
      </div>
      <div class="col-lg-5 text-center d-none d-lg-block">
        <i class="fa-solid fa-message fa-7x text-white opacity-50"></i>
      </div>
    </div>
    <div class="blob b1"></div><div class="blob b2"></div>
  </section>

  <!-- CONTACT INFO -->
  <section class="mb-5">
    <div class="row g-3">
      <div class="col-md-6 col-lg-3">
        <div class="info-card p-3 h-100">
          <div class="icon mb-2"><i class="fa-solid fa-location-dot"></i></div>
          <div class="small text-secondary">Address</div>
          <div>Serena Studio, Kuala Lumpur</div>
        </div>
      </div>
      <div class="col-md-6 col-lg-3">
        <div class="info-card p-3 h-100">
          <div class="icon mb-2"><i class="fa-solid fa-envelope"></i></div>
          <div class="small text-secondary">Email</div>
          <div>hello@serena.example</div>
        </div>
      </div>
      <div class="col-md-6 col-lg-3">
        <div class="info-card p-3 h-100">
          <div class="icon mb-2"><i class="fa-solid fa-phone"></i></div>
          <div class="small text-secondary">Phone</div>
          <div>+60 1X-XXXX XXXX</div>
        </div>
      </div>
      <div class="col-md-6 col-lg-3">
        <div class="info-card p-3 h-100">
          <div class="icon mb-2"><i class="fa-solid fa-clock"></i></div>
          <div class="small text-secondary">Hours</div>
          <div>Mon–Fri, 9:00–18:00</div>
        </div>
      </div>
    </div>
  </section>

  <!-- MAP + FAQ -->
  <section class="mb-5">
    <div class="row g-4">
      <div class="col-lg-6">
        <h2 class="section-title h4 mb-3">Find us</h2>
        <div class="ratio ratio-16x9 rounded-4 overflow-hidden shadow-sm border">
          <!-- Replace with your exact address/business name -->
          <iframe
            src="https://www.google.com/maps?q=Kuala+Lumpur&output=embed"
            referrerpolicy="no-referrer-when-downgrade"
            allowfullscreen="" loading="lazy"></iframe>
        </div>
      </div>

      <div class="col-lg-6">
        <h2 class="section-title h4 mb-3">FAQ</h2>
        <div class="accordion" id="faq">
          <div class="accordion-item">
            <h2 class="accordion-header" id="q1">
              <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#a1">How long does delivery take?</button>
            </h2>
            <div id="a1" class="accordion-collapse collapse show" data-bs-parent="#faq">
              <div class="accordion-body">
                Standard delivery is 2–5 business days. Track with your <strong>order code</strong>.
              </div>
            </div>
          </div>

          <div class="accordion-item">
            <h2 class="accordion-header" id="q2">
              <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#a2">What payment methods do you accept?</button>
            </h2>
            <div id="a2" class="accordion-collapse collapse" data-bs-parent="#faq">
              <div class="accordion-body">
                We support <em>Bank</em>, <em>Card</em>, and <em>Cash on Delivery</em>.
              </div>
            </div>
          </div>

          <div class="accordion-item">
            <h2 class="accordion-header" id="q3">
              <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#a3">Can I cancel or change my order?</button>
            </h2>
            <div id="a3" class="accordion-collapse collapse" data-bs-parent="#faq">
              <div class="accordion-body">
                You can cancel while status is <strong>pending</strong>. After that, contact support.
              </div>
            </div>
          </div>

          <div class="accordion-item">
            <h2 class="accordion-header" id="q4">
              <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#a4">What’s your return policy?</button>
            </h2>
            <div id="a4" class="accordion-collapse collapse" data-bs-parent="#faq">
              <div class="accordion-body">
                Returns within 14 days if unused and in original packaging.
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>

</asp:Content>
