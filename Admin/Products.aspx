<%@ Page Language="C#" MasterPageFile="~/MasterPages/Admin.master"
    AutoEventWireup="true" CodeFile="Products.aspx.cs"
    Inherits="serena.Admin.ProductsPage" %>

<asp:Content ID="t" ContentPlaceHolderID="TitleContent" runat="server">Products</asp:Content>

<asp:Content ID="m" ContentPlaceHolderID="MainContent" runat="server">
  <div class="row">
    <div class="col-lg-7">
      <div class="card shadow-sm mb-4">
        <div class="card-header bg-white"><strong>Add / Edit Product</strong></div>
        <div class="card-body">
          <asp:Label ID="lblMsg" runat="server" CssClass="alert d-none" EnableViewState="false"></asp:Label>

          <asp:HiddenField ID="hidId" runat="server" />

          <div class="mb-3">
            <label for="ddlCat" class="form-label">Category</label>
            <asp:DropDownList ID="ddlCat" runat="server" CssClass="form-select"></asp:DropDownList>
          </div>

          <div class="mb-3">
            <label for="txtName" class="form-label">Name</label>
            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" MaxLength="255" />
          </div>

          <div class="mb-3">
            <label for="txtDesc" class="form-label">Description <span class="text-muted">(optional)</span></label>
            <asp:TextBox ID="txtDesc" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" />
          </div>

          <div class="row">
            <div class="col-md-4 mb-3">
              <label for="txtStock" class="form-label">Stock</label>
              <asp:TextBox ID="txtStock" runat="server" TextMode="Number" CssClass="form-control" />
            </div>
            <div class="col-md-4 mb-3">
              <label for="txtPrice" class="form-label">Price</label>
              <asp:TextBox ID="txtPrice" runat="server" TextMode="Number" CssClass="form-control" />
            </div>
            <div class="col-md-4 mb-3">
              <div class="form-check mt-4">
                <asp:CheckBox ID="chkShow" runat="server" />
                <asp:Label runat="server" AssociatedControlID="chkShow" CssClass="form-check-label">Visible (is_show)</asp:Label>
              </div>
            </div>
          </div>

          <div class="mb-3">
            <label for="fuImg" class="form-label">Image (jpg, png, gif)</label>
            <asp:FileUpload ID="fuImg" runat="server" CssClass="form-control" />
            <div class="form-text"><asp:Literal ID="litImgHint" runat="server" /></div>
          </div>

          <div class="d-flex gap-2">
            <asp:Button ID="btnSave" runat="server" CssClass="btn btn-primary" Text="Save" OnClick="btnSave_Click" />
            <asp:Button ID="btnCancel" runat="server" CssClass="btn btn-outline-secondary" Text="Cancel" OnClick="btnCancel_Click" CausesValidation="false" />
          </div>
        </div>
      </div>
    </div>

    <!-- Filters -->
    <div class="col-lg-12">
      <div class="card shadow-sm mb-3">
        <div class="card-header bg-white"><strong>Filter</strong></div>
        <div class="card-body">
          <div class="row g-3 align-items-end">
            <div class="col-md-4">
              <label for="txtQ" class="form-label">Name contains</label>
              <asp:TextBox ID="txtQ" runat="server" CssClass="form-control" />
            </div>
            <div class="col-md-3">
              <label for="ddlFilterCat" class="form-label">Category</label>
              <asp:DropDownList ID="ddlFilterCat" runat="server" CssClass="form-select"></asp:DropDownList>
            </div>
            <div class="col-md-2">
              <label for="ddlFilterShow" class="form-label">Visibility</label>
              <asp:DropDownList ID="ddlFilterShow" runat="server" CssClass="form-select">
                <asp:ListItem Text="All" Value="" />
                <asp:ListItem Text="Shown" Value="1" />
                <asp:ListItem Text="Hidden" Value="0" />
              </asp:DropDownList>
            </div>
            <div class="col-md-3">
              <label for="ddlSort" class="form-label">Sort</label>
              <asp:DropDownList ID="ddlSort" runat="server" CssClass="form-select">
                <asp:ListItem Text="Name (A→Z)" Value="name_asc" />
                <asp:ListItem Text="Name (Z→A)" Value="name_desc" />
                <asp:ListItem Text="Price (Low→High)" Value="price_asc" />
                <asp:ListItem Text="Price (High→Low)" Value="price_desc" />
                <asp:ListItem Text="Stock (Low→High)" Value="stock_asc" />
                <asp:ListItem Text="Stock (High→Low)" Value="stock_desc" />
              </asp:DropDownList>
            </div>
          </div>
          <div class="mt-3 d-flex gap-2">
            <asp:Button ID="btnFilter" runat="server" CssClass="btn btn-outline-primary" Text="Apply Filters" OnClick="btnFilter_Click" />
            <asp:Button ID="btnReset" runat="server" CssClass="btn btn-outline-secondary" Text="Reset" OnClick="btnReset_Click" CausesValidation="false" />
          </div>
        </div>
      </div>
    </div>

    <!-- Table -->
    <div class="col-lg-12">
      <div class="card shadow-sm">
        <div class="card-header bg-white d-flex justify-content-between align-items-center">
          <strong>All Products</strong>
          <span class="small text-muted"><asp:Literal ID="litTotal" runat="server" /></span>
        </div>
        <div class="card-body p-0">
          <div class="table-responsive">
            <table class="table table-sm align-middle mb-0">
              <thead class="table-light">
                <tr>
                  <th style="width:6%">No.</th>
                  <th style="width:25%">Name</th>
                  <th style="width:15%">Category</th>
                  <th class="text-end" style="width:12%">Price</th>
                  <th class="text-end" style="width:12%">Stock</th>
                  <th style="width:10%">Status</th>
                  <th class="text-end" style="width:20%">Actions</th>
                </tr>
              </thead>
              <tbody>
                <asp:Literal ID="litRows" runat="server" />
              </tbody>
            </table>
          </div>
          <!-- Pager directly under the table -->
          <div class="p-2 border-top">
            <asp:Literal ID="pager" runat="server" />
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- Image preview modal -->
  <div class="modal fade" id="imgModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title">Product Image</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body text-center">
          <img id="imgPreview" src="" alt="Product image" class="img-fluid rounded" />
        </div>
      </div>
    </div>
  </div>

  <script>
      document.addEventListener('click', function (e) {
          var btn = e.target.closest('.view-img');
          if (!btn) return;
          e.preventDefault();
          var src = btn.getAttribute('data-src');
          var img = document.getElementById('imgPreview');
          if (img) img.setAttribute('src', src || '');
          var modal = new bootstrap.Modal(document.getElementById('imgModal'));
          modal.show();
      });
  </script>

  <script>
      (function () {
          var m = document.getElementById('<%= lblMsg.ClientID %>');
          if (m && m.textContent && m.textContent.trim().length > 0) m.classList.remove('d-none');
      })();
  </script>
</asp:Content>
