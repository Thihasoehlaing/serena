<%@ Page Language="C#" MasterPageFile="~/MasterPages/Site.master"
    AutoEventWireup="true" CodeFile="Catalog.aspx.cs"
    Inherits="serena.Site.CatalogPage" %>

<asp:Content ID="t" ContentPlaceHolderID="TitleContent" runat="server">Shop</asp:Content>

<asp:Content ID="m" ContentPlaceHolderID="MainContent" runat="server">
    

  <div class="container py-4">
    <div class="row g-4">

      <!-- Filters -->
      <aside class="col-lg-3">
        <div class="card shadow-sm">
          <div class="card-header"><h5 class="m-0">Filters</h5></div>
          <div class="card-body">

            <div class="mb-3">
              <label class="form-label">Search (Name)</label>
              <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Product name..."></asp:TextBox>
            </div>

            <div class="mb-3">
              <label class="form-label">Category</label>
              <asp:RadioButtonList ID="rblCategories" runat="server" CssClass="list-unstyled"></asp:RadioButtonList>
            </div>

            <div class="mb-3">
              <label class="form-label">Price</label>
              <div class="d-flex gap-2">
                <asp:TextBox ID="txtPriceMin" runat="server" CssClass="form-control" placeholder="Min"></asp:TextBox>
                <asp:TextBox ID="txtPriceMax" runat="server" CssClass="form-control" placeholder="Max"></asp:TextBox>
              </div>
            </div>

            <div class="d-flex gap-2">
              <asp:Button ID="btnApply" runat="server" Text="Apply" CssClass="btn btn-secondary w-100" OnClick="btnApply_Click" />
              <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-outline-secondary w-100" OnClick="btnClear_Click" />
            </div>

          </div>
        </div>
      </aside>

      <!-- Products -->
      <section class="col-lg-9">
        <div class="d-flex align-items-center justify-content-between mb-2">
          <h4 class="m-0 text-light">Products</h4>
          <small class="text-muted">10 per page</small>
        </div>

        <!-- 5 columns x 2 rows -->
        <asp:ListView ID="lvProducts" runat="server"
            OnItemCommand="lvProducts_ItemCommand"
            OnPagePropertiesChanging="lvProducts_PagePropertiesChanging">
          <LayoutTemplate>
            <div class="row row-cols-2 row-cols-md-3 row-cols-lg-5 g-3">
              <asp:PlaceHolder ID="itemPlaceholder" runat="server"></asp:PlaceHolder>
            </div>
          </LayoutTemplate>

          <ItemTemplate>
  <div class="col">
    <div class="card h-100 shadow-lg border-0">
      <a href='<%# GetProductUrl(Eval("name")) %>' class="text-decoration-none">
        <img class="card-img-top"
             src='<%# GetProductImageUrl(Eval("image")) %>'
             alt='<%# Html(Eval("name")) %>'
             style="object-fit:cover;height:200px;"
             onerror="this.onerror=null;this.src='https://via.placeholder.com/600x400?text=No+Image';" />
      </a>

      <div class="card-body d-flex flex-column">
        <h6 class="card-title mb-1">
          <a href='<%# GetProductUrl(Eval("name")) %>' class="text-decoration-none text-light">
            <%# Html(Eval("name")) %>
          </a>
        </h6>
        <div class="small text-muted mb-2">Stock: <%# Eval("stock") %></div>

        <div class="mt-auto d-flex justify-content-between align-items-center">
          <span class="fw-semibold">RM <%# Convert.ToDecimal(Eval("price")).ToString("N2") %></span>
        </div>

        <div class="d-flex align-items-center mt-2">
          <asp:Button ID="btnMinus" runat="server" Text="-" CommandName="Decrement"
            CommandArgument='<%# Eval("id") %>' CssClass="btn btn-sm btn-outline-secondary" />
          <asp:TextBox ID="txtQty" runat="server" Text="1" CssClass="form-control text-center mx-1" Style="width:50px;" />
          <asp:Button ID="btnPlus" runat="server" Text="+" CommandName="Increment"
            CommandArgument='<%# Eval("id") %>' CssClass="btn btn-sm btn-outline-secondary" />
          <asp:LinkButton ID="btnAdd" runat="server"
              CommandName="AddToCart" CommandArgument='<%# Eval("id") %>'
              CssClass="btn btn-sm btn-secondary ms-2"
              Enabled='<%# Convert.ToInt32(Eval("stock")) > 0 %>'>
            <i class="fa-solid fa-cart-plus"></i>
          </asp:LinkButton>
        </div>
      </div>
    </div>
  </div>
</ItemTemplate>



          <EmptyDataTemplate>
            <div class="alert alert-info mb-0">No products found.</div>
          </EmptyDataTemplate>
        </asp:ListView>

        <!-- Dark pagination: « 1 2 … » with querystring ?page= -->
        <div class="d-flex justify-content-center mt-3">
  <div class="pager-wrap">
    <asp:DataPager ID="pager" runat="server"
      PagedControlID="lvProducts"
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

      </section>

    </div>
  </div>
</asp:Content>
