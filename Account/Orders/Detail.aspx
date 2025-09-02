<%@ Page Language="C#"
    MasterPageFile="~/MasterPages/Site.master"
    AutoEventWireup="true"
    CodeFile="Detail.aspx.cs"
    Inherits="serena.Site.Account.Orders.OrderDetailPage" %>

<asp:Content ID="t" ContentPlaceHolderID="TitleContent" runat="server">
  Order Detail
</asp:Content>

<asp:Content ID="m" ContentPlaceHolderID="MainContent" runat="server">
  <div class="container min-vh-60 py-4">

    <!-- Alert -->
    <div id="alertMsg" runat="server"></div>

    <!-- Header -->
    <div class="d-flex flex-wrap align-items-center justify-content-between mb-3">
      <h2 class="mb-2 mb-md-0">
        Order <span class="text-secondary">(<asp:Literal ID="litOrderCode" runat="server" />)</span>
      </h2>
      <div class="d-flex gap-2">
        <!-- NO Target attribute here -->
        <asp:HyperLink ID="lnkReceipt" runat="server" CssClass="btn btn-secondary">
          Receipt
        </asp:HyperLink>
        <asp:HyperLink ID="lnkBack" runat="server" CssClass="btn btn-outline-secondary" NavigateUrl="~/Account/Orders/Index.aspx">
          Back to Orders
        </asp:HyperLink>
      </div>
    </div>

    <!-- Summary + Shipping -->
    <div class="row g-3">
      <div class="col-lg-4">
        <div class="card h-100">
          <div class="card-body">
            <h5 class="card-title">Summary</h5>
            <dl class="row mb-0">
              <dt class="col-5">Status</dt>
              <dd class="col-7">
                <span id="lblStatus" runat="server" class="badge rounded-pill"></span>
              </dd>

              <dt class="col-5">Payment</dt>
              <dd class="col-7"><asp:Literal ID="litPayment" runat="server" /></dd>

              <dt class="col-5">Order Date</dt>
              <dd class="col-7"><asp:Literal ID="litOrderDate" runat="server" /></dd>

              <dt class="col-5">Total Qty</dt>
              <dd class="col-7"><asp:Literal ID="litTotalQty" runat="server" /></dd>

              <dt class="col-5">Amount</dt>
              <dd class="col-7">RM <asp:Literal ID="litTotalAmt" runat="server" /></dd>
            </dl>
          </div>
        </div>
      </div>

      <div class="col-lg-8">
        <div class="card h-100">
          <div class="card-body">
            <h5 class="card-title">Shipping</h5>
            <div class="row">
              <div class="col-md-6">
                <div class="small text-secondary mb-1">Recipient</div>
                <div><asp:Literal ID="litShipName" runat="server" /></div>
                <div class="text-secondary"><asp:Literal ID="litShipPhone" runat="server" /></div>
              </div>
              <div class="col-md-6">
                <div class="small text-secondary mb-1">Address</div>
                <div><asp:Literal ID="litShipAddr" runat="server" /></div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Items -->
    <div class="card mt-4">
      <div class="card-body">
        <h5 class="card-title">Items</h5>
        <asp:Literal ID="litItemsTable" runat="server" />
      </div>
    </div>

    <!-- Activity -->
    <div class="card mt-4">
      <div class="card-body">
        <h5 class="card-title">Activity</h5>
        <asp:Repeater ID="rptLogs" runat="server">
          <HeaderTemplate>
            <div class="list-group list-group-flush">
          </HeaderTemplate>
          <ItemTemplate>
            <div class="list-group-item d-flex justify-content-between">
              <div class="fw-semibold"><%# Container.Page.GetType().GetMethod("Upper").Invoke(Container.Page, new object[]{ Eval("status") }) %></div>
              <div class="text-secondary small"><%# Container.Page.GetType().GetMethod("FmtDate").Invoke(Container.Page, new object[]{ Eval("created_at") }) %></div>
            </div>
          </ItemTemplate>
          <FooterTemplate>
            </div>
          </FooterTemplate>
        </asp:Repeater>
        <asp:PlaceHolder ID="phNoLogs" runat="server" Visible="false">
          <div class="text-secondary fst-italic">No activity yet.</div>
        </asp:PlaceHolder>
      </div>
    </div>

  </div>
</asp:Content>
