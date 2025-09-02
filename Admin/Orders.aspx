<%@ Page Language="C#" MasterPageFile="~/MasterPages/Admin.master"
    AutoEventWireup="true" CodeFile="Orders.aspx.cs"
    Inherits="serena.Admin.OrdersPage" %>

<asp:Content ID="t" ContentPlaceHolderID="TitleContent" runat="server">Orders</asp:Content>

<asp:Content ID="m" ContentPlaceHolderID="MainContent" runat="server">
  <style>
    /* ===== White theme status bar ===== */
    .status-bar { background:#f8f9fa; border-radius:12px; padding:12px; display:flex; gap:16px; flex-wrap:wrap; }
    .status-pill {
      display:inline-flex; align-items:center; gap:12px; padding:10px 16px; border-radius:12px;
      text-decoration:none; text-transform:uppercase; font-weight:700; letter-spacing:.4px;
      background:#fff; border:2px solid #dee2e6; color:#212529; box-shadow:0 1px 2px rgba(0,0,0,.03);
    }
    .status-pill .count {
      width:26px; height:26px; border-radius:9999px; display:inline-flex; align-items:center; justify-content:center;
      background:#e9ecef; color:#495057; font-weight:700; font-size:.9rem;
    }
    .pill-all       { border-color:#ced4da; }
    .pill-pending   { border-color:#d4b24e; color:#b58900; }
    .pill-accepted  { border-color:#5ab2f6; color:#0d6efd; }
    .pill-delivering{ border-color:#86a6ff; color:#3759e6; }
    .pill-delivered { border-color:#6fd08b; color:#198754; }
    .pill-canceled  { border-color:#ff8a8a; color:#dc3545; }
    /* Selected pill: background = border color, text = white */
    .status-pill.active { color:#fff; }
    .status-pill.active .count { background:rgba(255,255,255,.25); color:#fff; }

    /* Active colors per status */
    .status-pill.pill-all.active        { background:#ced4da; border-color:#ced4da; }
    .status-pill.pill-pending.active    { background:#d4b24e; border-color:#d4b24e; }
    .status-pill.pill-accepted.active   { background:#5ab2f6; border-color:#5ab2f6; }
    .status-pill.pill-delivering.active { background:#86a6ff; border-color:#86a6ff; }
    .status-pill.pill-delivered.active  { background:#6fd08b; border-color:#6fd08b; }
    .status-pill.pill-canceled.active   { background:#ff8a8a; border-color:#ff8a8a; }

  </style>

  <div class="row">
    <!-- 1) STATUS BAR -->
    <div class="col-lg-12 mb-3">
      <div class="status-bar">
        <asp:Literal ID="litStatusPills" runat="server" />
      </div>
    </div>

    <!-- 2) TOTAL + FILTERS -->
    <div class="col-lg-12">
      <div class="card shadow-sm mb-3">
        <div class="card-header bg-white d-flex align-items-center justify-content-between">
          <strong>Filters</strong>
          <span class="text-muted"><asp:Literal ID="litTotal" runat="server" /></span>
        </div>
        <div class="card-body">
          <asp:Label ID="lblMsg" runat="server" CssClass="alert d-none" EnableViewState="false"></asp:Label>

          <div class="row g-3 align-items-end">
            <div class="col-md-4">
              <label for="txtCode" class="form-label">Order Code</label>
              <asp:TextBox ID="txtCode" runat="server" CssClass="form-control" />
            </div>
            <div class="col-md-4">
              <label for="txtName" class="form-label">Customer Name</label>
              <asp:TextBox ID="txtName" runat="server" CssClass="form-control" />
            </div>
            <div class="col-md-2">
              <label for="txtFrom" class="form-label">Order From</label>
              <asp:TextBox ID="txtFrom" runat="server" CssClass="form-control" TextMode="Date" />
            </div>
            <div class="col-md-2">
              <label for="txtTo" class="form-label">Order To</label>
              <asp:TextBox ID="txtTo" runat="server" CssClass="form-control" TextMode="Date" />
            </div>
          </div>

          <div class="mt-3 d-flex gap-2">
            <asp:Button ID="btnFilter" runat="server" CssClass="btn btn-outline-primary" Text="Apply" OnClick="btnFilter_Click" />
            <asp:Button ID="btnReset" runat="server" CssClass="btn btn-outline-secondary" Text="Reset" OnClick="btnReset_Click" CausesValidation="false" />
          </div>
        </div>
      </div>
    </div>

    <!-- 3) TABLE -->
    <div class="col-lg-12">
      <div class="card shadow-sm">
        <div class="card-body p-0">
          <div class="table-responsive">
            <table class="table table-sm align-middle mb-0">
              <thead class="table-light">
                <tr>
                  <th style="width:6%">No.</th>
                  <th style="width:16%">Order Code</th>
                  <th style="width:24%">Customer</th>
                  <th style="width:12%">Payment</th>
                  <th class="text-end" style="width:12%">Total</th>
                  <th style="width:14%">Status</th>
                  <th style="width:12%">Order Date</th>
                  <th class="text-end" style="width:4%">Actions</th>
                </tr>
              </thead>
              <tbody>
                <asp:Literal ID="litRows" runat="server" />
              </tbody>
            </table>
          </div>
          <div class="p-2 border-top">
            <asp:Literal ID="pager" runat="server" />
          </div>
        </div>
      </div>
    </div>
  </div>

  <script>
      (function () {
          var m = document.getElementById('<%= lblMsg.ClientID %>');
          if (m && m.textContent && m.textContent.trim().length > 0) m.classList.remove('d-none');
      })();
  </script>
</asp:Content>
