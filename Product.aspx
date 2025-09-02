<%@ Page Language="C#" MasterPageFile="~/MasterPages/Site.master"
    AutoEventWireup="true" CodeFile="Product.aspx.cs"
    Inherits="serena.Site.ProductPage" %>

<asp:Content ID="t" ContentPlaceHolderID="TitleContent" runat="server">
  Product
</asp:Content>

<asp:Content ID="m" ContentPlaceHolderID="MainContent" runat="server">
  <div class="container py-4">

    <asp:Panel ID="pnlNotFound" runat="server" Visible="false">
      <div class="alert alert-warning">Product not found.</div>
      <a class="btn btn-outline-secondary" href="~/Catalog.aspx" runat="server">Back to Catalog</a>
    </asp:Panel>

    <asp:Panel ID="pnlProduct" runat="server" Visible="false">
      <div class="mb-3">
        <asp:HyperLink ID="lnkBack" runat="server" CssClass="btn btn-sm btn-outline-secondary">
          &laquo; Back to Catalog
        </asp:HyperLink>
      </div>

      <div class="row g-4 align-items-start">
        <!-- Image -->
        <div class="col-lg-5">
          <div class="card border-0 shadow-sm">
            <img id="imgProduct" runat="server" class="w-100"
                 alt="Product image" style="object-fit:cover; max-height:520px;" />
          </div>
        </div>

        <!-- Details -->
        <div class="col-lg-7 text-light">
          <h2 class="h4 mb-2"><asp:Literal ID="litName" runat="server" /></h2>
          <div class="small text-muted mb-2">
            Category: <asp:Literal ID="litCategory" runat="server" />
          </div>

          <div class="d-flex align-items-center gap-3 mb-3">
            <span class="fs-5 fw-semibold">RM <asp:Literal ID="litPrice" runat="server" /></span>
            <span id="badgeStock" runat="server" class="badge"></span>
          </div>

          <div class="mb-4">
            <asp:Literal ID="litDesc" runat="server" />
          </div>

          <!-- Quantity & Add to cart -->
          <div class="d-flex align-items-center">
            <asp:Button ID="btnMinus" runat="server" Text="-" CssClass="btn btn-outline-secondary"
                        OnClick="btnMinus_Click" />
            <asp:TextBox ID="txtQty" runat="server" Text="1"
                         CssClass="form-control text-center mx-2" Style="width:70px;" />
            <asp:Button ID="btnPlus" runat="server" Text="+" CssClass="btn btn-outline-secondary"
                        OnClick="btnPlus_Click" />
            <asp:LinkButton ID="btnAdd" runat="server" CssClass="btn btn-secondary ms-3"
                            OnClick="btnAdd_Click">
              <i class="fa-solid fa-cart-plus"></i>
              <span class="ms-1">Add to cart</span>
            </asp:LinkButton>
          </div>
        </div>
      </div>
    </asp:Panel>

  </div>
</asp:Content>
