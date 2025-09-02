<%@ Page Language="C#" MasterPageFile="~/MasterPages/Admin.master"
    AutoEventWireup="true" CodeFile="Dashboard.aspx.cs"
    Inherits="serena.Admin.Dashboard" %>

<asp:Content ID="c1" ContentPlaceHolderID="TitleContent" runat="server">Dashboard</asp:Content>

<asp:Content ID="c2" ContentPlaceHolderID="MainContent" runat="server">
  <!-- KPIs -->
  <div class="row g-3">
    <div class="col-md-3">
      <div class="card shadow-sm h-100">
        <div class="card-body">
          <div class="text-muted small">Orders Today</div>
          <div class="display-6"><asp:Literal ID="litOrdersToday" runat="server" /></div>
          <a class="small" href="<%: ResolveUrl("~/Admin/Orders.aspx?filter=today") %>">View</a>
        </div>
      </div>
    </div>
    <div class="col-md-3">
      <div class="card shadow-sm h-100">
        <div class="card-body">
          <div class="text-muted small">Revenue Today</div>
          <div class="display-6"><asp:Literal ID="litRevenueToday" runat="server" /></div>
          <span class="small text-muted">excludes cancelled</span>
        </div>
      </div>
    </div>
    <div class="col-md-3">
      <div class="card shadow-sm h-100">
        <div class="card-body">
          <div class="text-muted small">Pending</div>
          <div class="display-6"><asp:Literal ID="litPending" runat="server" /></div>
          <a class="small" href="<%: ResolveUrl("~/Admin/Orders.aspx?status=pending") %>">Process</a>
        </div>
      </div>
    </div>
    <div class="col-md-3">
      <div class="card shadow-sm h-100">
        <div class="card-body">
          <div class="text-muted small">Delivering</div>
          <div class="display-6"><asp:Literal ID="litDelivering" runat="server" /></div>
          <a class="small" href="<%: ResolveUrl("~/Admin/Orders.aspx?status=delivering") %>">Track</a>
        </div>
      </div>
    </div>
  </div>

  <!-- Lists -->
  <div class="row g-3 mt-1">
    <div class="col-lg-7">
      <div class="card shadow-sm">
        <div class="card-header bg-white">
          <strong>Latest Orders</strong>
        </div>
        <div class="card-body p-0">
          <div class="table-responsive">
            <table class="table table-sm align-middle mb-0">
              <thead class="table-light">
                <tr>
                  <th>Code</th>
                  <th>Customer</th>
                  <th>Date</th>
                  <th class="text-end">Amount</th>
                  <th>Status</th>
                  <th></th>
                </tr>
              </thead>
              <tbody id="latestOrdersBody" runat="server">
                <asp:Literal ID="litLatestOrders" runat="server" />
              </tbody>
            </table>
          </div>
        </div>
        <div class="card-footer bg-white text-end">
          <a class="btn btn-sm btn-outline-secondary" href="<%: ResolveUrl("~/Admin/Orders.aspx") %>">All Orders</a>
        </div>
      </div>
    </div>

    <div class="col-lg-5">
      <div class="card shadow-sm">
        <div class="card-header bg-white">
          <strong>Low Stock (≤ 5)</strong>
        </div>
        <div class="card-body p-0">
          <div class="table-responsive">
            <table class="table table-sm align-middle mb-0">
              <thead class="table-light">
                <tr>
                  <th>Product</th>
                  <th class="text-end">Stock</th>
                  <th></th>
                </tr>
              </thead>
              <tbody>
                <asp:Literal ID="litLowStock" runat="server" />
              </tbody>
            </table>
          </div>
        </div>
        <div class="card-footer bg-white text-end">
          <a class="btn btn-sm btn-outline-secondary" href="<%: ResolveUrl("~/Admin/Products.aspx") %>">Manage Products</a>
        </div>
      </div>
    </div>
  </div>
</asp:Content>
