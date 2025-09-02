<%@ Page Language="C#" MasterPageFile="~/MasterPages/Admin.master"
    AutoEventWireup="true" CodeFile="OrderView.aspx.cs"
    Inherits="serena.Admin.OrderViewPage" %>

<asp:Content ID="t" ContentPlaceHolderID="TitleContent" runat="server">
  Order <asp:Literal ID="litTitleCode" runat="server" />
</asp:Content>

<asp:Content ID="m" ContentPlaceHolderID="MainContent" runat="server">

  <style>
    /* Status badges (UI uppercase; DB stores lowercase) */
    .status-badge { text-transform: uppercase; font-weight:600; }
    .status-pending   { background:#fff3cd; color:#856404; }
    .status-accepted  { background:#cff4fc; color:#055160; }
    .status-delivering{ background:#cfe2ff; color:#084298; }
    .status-delivered { background:#d1e7dd; color:#0f5132; }
    .status-canceled  { background:#f8d7da; color:#842029; }

    .icon { width:1.1rem; display:inline-block; text-align:center; }
    .kv .k { color:#6c757d; font-size:.85rem; text-transform:uppercase; letter-spacing:.02em; }
    .kv .v { font-weight:600; }
    .card-title i { color:#6c757d; }
  </style>

  <asp:HiddenField ID="hidId" runat="server" />

  <!-- Top header -->
  <div class="d-flex align-items-center justify-content-between mb-3">
    <div>
      <h4 class="mb-1">
        <i class="fa fa-hashtag me-1"></i>
        <span class="text-muted">Order</span> <asp:Literal ID="litOrderCode" runat="server" />
      </h4>
      <div class="small text-muted">
        <i class="fa fa-calendar me-1"></i>
        Placed on: <asp:Literal ID="litOrderDate" runat="server" />
      </div>
    </div>
    <div class="text-end">
      <span id="badgeStatus" runat="server" class="badge status-badge"></span>
      <a class="btn btn-sm btn-outline-secondary ms-2" href="Orders.aspx">
        <i class="fa fa-arrow-left me-1"></i> Back to Orders
      </a>
    </div>
  </div>

  <asp:Label ID="lblMsg" runat="server" CssClass="alert d-none" EnableViewState="false"></asp:Label>

  <div class="row">
    <!-- LEFT: actions + order detail + items + logs -->
    <div class="col-lg-8">

      <!-- Status actions -->
      <div class="card shadow-sm mb-3">
        <div class="card-header bg-white">
          <strong class="card-title"><i class="fa fa-exchange me-2"></i>Status</strong>
        </div>
        <div class="card-body d-flex flex-wrap gap-2">
          <!-- Show/hide from code-behind based on current status -->
          <asp:Button ID="btnAccept"      runat="server" Visible="false" CssClass="btn btn-primary"
                      Text="Accept" OnClick="btnAccept_Click" />
          <asp:Button ID="btnDelivering"  runat="server" Visible="false" CssClass="btn btn-info"
                      Text="Start Delivering" OnClick="btnDelivering_Click" />
          <asp:Button ID="btnDelivered"   runat="server" Visible="false" CssClass="btn btn-success"
                      Text="Mark as Delivered" OnClick="btnDelivered_Click" />
          <asp:Button ID="btnCancel"      runat="server" Visible="false" CssClass="btn btn-danger"
                      Text="Cancel Order" OnClick="btnCancel_Click"
                      OnClientClick="return confirm('Cancel this order?');" />
        </div>
      </div>

      <!-- Order detail -->
      <div class="card shadow-sm mb-3">
        <div class="card-header bg-white">
          <strong class="card-title"><i class="fa fa-file-text-o me-2"></i>Order Detail</strong>
        </div>
        <div class="card-body">
          <div class="row kv">
            <div class="col-md-6 mb-3">
              <div class="k"><i class="fa fa-hashtag icon me-1"></i>Order Code</div>
              <div class="v"><asp:Literal ID="litDetailCode" runat="server" /></div>
            </div>
            <div class="col-md-6 mb-3">
              <div class="k"><i class="fa fa-credit-card icon me-1"></i>Payment</div>
              <div class="v"><asp:Literal ID="litPayment" runat="server" /></div>
            </div>
            <div class="col-md-6 mb-3">
              <div class="k"><i class="fa fa-cubes icon me-1"></i>Total Quantity</div>
              <div class="v"><asp:Literal ID="litTotalQty" runat="server" /></div>
            </div>
            <div class="col-md-6 mb-3">
              <div class="k"><i class="fa fa-money-bill icon me-1"></i>Total Amount</div>
              <div class="v">RM <asp:Literal ID="litTotalAmount" runat="server" /></div>
            </div>
            <div class="col-md-6 mb-1">
              <div class="k"><i class="fa fa-info-circle icon me-1"></i>Status</div>
              <div class="v"><asp:Literal ID="litStatusUpper" runat="server" /></div>
            </div>
            <div class="col-md-6 mb-1">
              <div class="k"><i class="fa fa-calendar icon me-1"></i>Order Date</div>
              <div class="v"><asp:Literal ID="litDetailDate" runat="server" /></div>
            </div>
          </div>
        </div>
      </div>

      <!-- Order items -->
      <div class="card shadow-sm mb-3">
        <div class="card-header bg-white">
          <strong class="card-title"><i class="fa fa-list-ul me-2"></i>Order Items</strong>
        </div>
        <div class="card-body p-0">
          <div class="table-responsive">
            <table class="table table-sm align-middle mb-0">
              <thead class="table-light">
                <tr>
                  <th style="width:8%">No.</th>
                  <th>Product</th>
                  <th class="text-end" style="width:14%">Unit Price</th>
                  <th class="text-end" style="width:12%">Qty</th>
                  <th class="text-end" style="width:16%">Subtotal</th>
                </tr>
              </thead>
              <tbody>
                <asp:Literal ID="litItemRows" runat="server" />
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <!-- Order logs (Date, By, Status) -->
      <div class="card shadow-sm mb-4">
        <div class="card-header bg-white">
          <strong class="card-title"><i class="fa fa-history me-2"></i>Order Logs</strong>
        </div>
        <div class="card-body p-0">
          <div class="table-responsive">
            <table class="table table-sm align-middle mb-0">
              <thead class="table-light">
                <tr>
                  <th style="width:28%">Date</th>
                  <th style="width:28%">By</th>
                  <th>Status</th>
                </tr>
              </thead>
              <tbody>
                <asp:Literal ID="litLogRows" runat="server" />
              </tbody>
            </table>
          </div>
        </div>
      </div>

    </div>

    <!-- RIGHT: customer info + shipping address -->
    <div class="col-lg-4">

      <!-- Customer information -->
      <div class="card shadow-sm mb-3">
        <div class="card-header bg-white">
          <strong class="card-title"><i class="fa fa-user-o me-2"></i>Customer Information</strong>
        </div>
        <div class="card-body">
          <div class="mb-2">
            <div class="k"><i class="fa fa-user icon me-1"></i>Name</div>
            <div class="v"><asp:Literal ID="litCustName" runat="server" /></div>
          </div>
          <div class="mb-2">
            <div class="k"><i class="fa fa-envelope-o icon me-1"></i>Email</div>
            <div class="v"><asp:Literal ID="litCustEmail" runat="server" /></div>
          </div>
          <div class="mb-1">
            <div class="k"><i class="fa fa-phone icon me-1"></i>Phone</div>
            <div class="v"><asp:Literal ID="litCustPhone" runat="server" /></div>
          </div>
        </div>
      </div>

      <!-- Shipping address -->
      <div class="card shadow-sm">
        <div class="card-header bg-white">
          <strong class="card-title"><i class="fa fa-map-marker me-2"></i>Shipping Address</strong>
        </div>
        <div class="card-body">
          <div class="mb-2">
            <div class="k"><i class="fa fa-home icon me-1"></i>Address</div>
            <div class="v"><asp:Literal ID="litAddrLine" runat="server" /></div>
          </div>
          <div class="row">
            <div class="col-6 mb-2">
              <div class="k"><i class="fa fa-map-o icon me-1"></i>Township</div>
              <div class="v"><asp:Literal ID="litTownship" runat="server" /></div>
            </div>
            <div class="col-6 mb-2">
              <div class="k"><i class="fa fa-tag icon me-1"></i>Postal Code</div>
              <div class="v"><asp:Literal ID="litPostal" runat="server" /></div>
            </div>
          </div>
          <div class="row">
            <div class="col-6 mb-2">
              <div class="k"><i class="fa fa-building-o icon me-1"></i>City</div>
              <div class="v"><asp:Literal ID="litCity" runat="server" /></div>
            </div>
            <div class="col-6 mb-2">
              <div class="k"><i class="fa fa-map-signs icon me-1"></i>State</div>
              <div class="v"><asp:Literal ID="litState" runat="server" /></div>
            </div>
          </div>
          <div>
            <div class="k"><i class="fa fa-flag-o icon me-1"></i>Country</div>
            <div class="v"><asp:Literal ID="litCountry" runat="server" /></div>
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
