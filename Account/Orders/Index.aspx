<%@ Page Language="C#"
    MasterPageFile="~/MasterPages/Site.master"
    AutoEventWireup="true"
    CodeFile="Index.aspx.cs"
    Inherits="serena.Site.Account.Orders.OrderIndexPage" %>

<asp:Content ID="t" ContentPlaceHolderID="TitleContent" runat="server">
  My Orders
</asp:Content>

<asp:Content ID="m" ContentPlaceHolderID="MainContent" runat="server">
  <div class="container min-vh-60 py-4">
  <!-- Header + search -->
  <div class="d-flex flex-wrap align-items-center justify-content-between mb-3">
    <h2 class="mb-2 mb-md-0">My Orders</h2>
    <div class="d-flex gap-2">
      <asp:Panel runat="server" CssClass="d-flex gap-2" DefaultButton="btnSearch">
  <asp:TextBox ID="txtCode" runat="server"
               CssClass="form-control"
               TextMode="Search"
               placeholder="Filter by Order Code" />
  <asp:Button ID="btnSearch" runat="server"
              CssClass="btn btn-secondary"
              Text="Search"
              OnClick="btnSearch_Click" />
</asp:Panel>
      <asp:HyperLink ID="lnkClear" runat="server" CssClass="btn btn-outline-secondary" Text="Clear" />
    </div>
  </div>

  <!-- Status dashboard (uppercase labels, color-coded; active=filled, inactive=outline) -->
  <div class="card mb-3">
    <div class="card-body p-3">
      <div class="d-flex flex-wrap gap-2">
        <asp:Repeater ID="rptStatus" runat="server">
          <ItemTemplate>
            <a class='<%# Eval("CssClass") %>' href='<%# Eval("Href") %>'>
              <span class="me-2"><%# Eval("LabelUpper") %></span>
              <span class="badge <%# Eval("BadgeClass") %>"><%# Eval("Count") %></span>
            </a>
          </ItemTemplate>
        </asp:Repeater>
      </div>
    </div>
  </div>

  <!-- Empty state -->
  <asp:PlaceHolder ID="phEmpty" runat="server" Visible="false">
    <div class="alert alert-info">No orders found.</div>
  </asp:PlaceHolder>

  <!-- Orders table (ListView + DataPager) -->
  <asp:ListView ID="lvOrders" runat="server">
    <LayoutTemplate>
      <div class="table-responsive">
        <table class="table table-dark table-hover align-middle">
          <thead>
            <tr>
              <th style="width:6%">No.</th>
              <th style="width:18%">Order Code</th>
              <th style="width:14%">Status</th>
              <th style="width:14%">Payment</th>
              <th class="text-end" style="width:8%">Qty</th>
              <th class="text-end" style="width:16%">Amount (RM)</th>
              <th style="width:16%">Order Date</th>
              <th class="text-end" style="width:8%">Actions</th>
            </tr>
          </thead>
          <tbody>
            <tr id="itemPlaceholder" runat="server"></tr>
          </tbody>
        </table>
      </div>
    </LayoutTemplate>

    <ItemTemplate>
      <tr>
        <td><%# GetRowNoLV(Container) %></td>
        <td><span class="fw-semibold"><%# Eval("order_code") %></span></td>
        <td>
          <span class='<%# StatusBadgeCss(Eval("status")) %>'>
            <%# Upper(Eval("status")) %>
          </span>
        </td>
        <td><%# Eval("payment") %></td>
        <td class="text-end"><%# Eval("total_qty") %></td>
        <td class="text-end"><%# string.Format("{0:N2}", Eval("total_amount")) %></td>
        <td><%# FmtDate(Eval("order_date")) %></td>
        <td class="text-end">
          <a class="btn btn-sm btn-secondary" href="<%# UrlForCode(Eval("order_code")) %>">View</a>
        </td>
      </tr>
    </ItemTemplate>
  </asp:ListView>

  <!-- Dark pagination: « 1 2 … » (same style as Catalog) -->
  <div class="d-flex justify-content-center mt-3">
    <div class="pager-wrap">
      <asp:DataPager ID="pager" runat="server"
        PagedControlID="lvOrders"
        PageSize="10"
        QueryStringField="page">
        <Fields>
          <asp:NextPreviousPagerField
            ShowFirstPageButton="false" ShowLastPageButton="false"
            ShowPreviousPageButton="true" ShowNextPageButton="false"
            ButtonType="Link" PreviousPageText="&laquo;"
            ButtonCssClass="page-link" RenderDisabledButtonsAsLabels="true" />
          <asp:NumericPagerField
            ButtonCount="10" ButtonType="Link"
            NumericButtonCssClass="page-link"
            CurrentPageLabelCssClass="page-link current" />
          <asp:NextPreviousPagerField
            ShowFirstPageButton="false" ShowLastPageButton="false"
            ShowPreviousPageButton="false" ShowNextPageButton="true"
            ButtonType="Link" NextPageText="&raquo;"
            ButtonCssClass="page-link" RenderDisabledButtonsAsLabels="true" />
        </Fields>
      </asp:DataPager>
    </div>
  </div>
  </div>
</asp:Content>
