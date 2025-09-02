<%@ Page Language="C#" MasterPageFile="~/MasterPages/Site.master"
    AutoEventWireup="true" CodeFile="Cart.aspx.cs"
    Inherits="serena.Site.CartPage" %>

<asp:Content ID="t" ContentPlaceHolderID="TitleContent" runat="server">Cart</asp:Content>

<asp:Content ID="m" ContentPlaceHolderID="MainContent" runat="server">
  <div class="container min-vh-60 py-4">

    <!-- Empty -->
    <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="text-light">
      <div class="alert alert-info">Your cart is empty.</div>
      <a class="btn btn-secondary" href="~/Catalog.aspx?page=1" runat="server">
        <i class="fa-solid fa-store me-1"></i> Continue Shopping
      </a>
    </asp:Panel>

    <!-- Cart -->
    <asp:Panel ID="pnlCart" runat="server" Visible="false" CssClass="text-light">
      <div class="d-flex align-items-center justify-content-between mb-3">
        <h2 class="h4 mb-0">Your Cart</h2>
        <div class="small text-muted">
          Items: <asp:Literal ID="litItemCount" runat="server" /> |
          Subtotal: RM <asp:Literal ID="litSubtotal" runat="server" />
        </div>
      </div>

      <div class="card border-0 shadow-sm mb-3">
        <div class="card-body p-0">
          <asp:Repeater ID="rptCart" runat="server" OnItemCommand="rptCart_ItemCommand">
            <HeaderTemplate>
              <div class="list-group list-group-flush">
            </HeaderTemplate>

            <ItemTemplate>
              <div class="list-group-item bg-transparent text-light">
                <div class="row g-3 align-items-center">
                  <!-- Image -->
                  <div class="col-3 col-md-2">
                    <a href='<%# GetProductUrl(Eval("name")) %>' class="d-block">
                      <img src='<%# GetProductImageUrl(Eval("image")) %>'
                           alt='<%# Html(Eval("name")) %>'
                           class="w-100 rounded"
                           style="object-fit:cover;height:90px;"
                           onerror="this.onerror=null;this.src='https://via.placeholder.com/300x200?text=No+Image';" />
                    </a>
                  </div>

                  <!-- Name & stock -->
                  <div class="col-9 col-md-4">
                    <a href='<%# GetProductUrl(Eval("name")) %>' class="text-decoration-none text-light">
                      <div class="fw-semibold"><%# Html(Eval("name")) %></div>
                    </a>
                    <div class="small text-muted">Stock: <%# Eval("stock") %></div>
                    <asp:HiddenField ID="hfProductId" runat="server" Value='<%# Eval("id") %>' />
                    <asp:HiddenField ID="hfStock" runat="server" Value='<%# Eval("stock") %>' />
                  </div>

                  <!-- Price -->
                  <div class="col-6 col-md-2">
                    <div>RM <%# Convert.ToDecimal(Eval("price")).ToString("N2") %></div>
                  </div>

                  <!-- Qty controls -->
                  <div class="col-6 col-md-2">
                    <div class="d-flex align-items-center">
                      <asp:LinkButton ID="btnDec" runat="server" CommandName="Dec"
                          CommandArgument='<%# Eval("id") %>'
                          CssClass="btn btn-sm btn-outline-secondary">-</asp:LinkButton>
                      <asp:TextBox ID="txtQty" runat="server" Text='<%# Eval("qty") %>'
                          CssClass="form-control text-center mx-2" Style="width:60px;" />
                      <asp:LinkButton ID="btnInc" runat="server" CommandName="Inc"
                          CommandArgument='<%# Eval("id") %>'
                          CssClass="btn btn-sm btn-outline-secondary">+</asp:LinkButton>
                    </div>
                  </div>

                  <!-- Line total + remove -->
                  <div class="col-12 col-md-2 d-flex align-items-center justify-content-between justify-content-md-end">
                    <div class="fw-semibold">RM <%# Convert.ToDecimal(Eval("subtotal")).ToString("N2") %></div>
                    <asp:LinkButton ID="btnRemove" runat="server" CommandName="Remove"
                        CommandArgument='<%# Eval("id") %>'
                        CssClass="btn btn-sm btn-outline-danger ms-3">
                      <i class="fa-solid fa-trash"></i>
                    </asp:LinkButton>
                  </div>
                </div>
              </div>
            </ItemTemplate>

            <FooterTemplate>
              </div>
            </FooterTemplate>
          </asp:Repeater>
        </div>
      </div>

      <!-- Summary / actions -->
      <div class="d-flex flex-wrap gap-2 justify-content-between align-items-center">
        <a class="btn btn-outline-secondary" href="~/Catalog.aspx?page=1" runat="server">
          &laquo; Continue Shopping
        </a>
        <div class="d-flex align-items-center gap-2">
          <span class="me-2">Subtotal: <span class="fw-semibold">RM <asp:Literal ID="litSubtotal2" runat="server" /></span></span>
          <asp:LinkButton ID="btnClear" runat="server" CssClass="btn btn-outline-danger" OnClick="btnClear_Click">
            Clear Cart
          </asp:LinkButton>
          <asp:LinkButton ID="btnCheckout" runat="server" CssClass="btn btn-secondary" OnClick="btnCheckout_Click">
            Checkout
          </asp:LinkButton>
        </div>
      </div>
    </asp:Panel>

  </div>
</asp:Content>
