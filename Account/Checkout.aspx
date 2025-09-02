<%@ Page Language="C#" MasterPageFile="~/MasterPages/Site.master"
    AutoEventWireup="true" CodeFile="Checkout.aspx.cs"
    Inherits="serena.Site.Account.CheckoutPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

  <div id="alertMsg" runat="server" visible="false"></div>

  <asp:PlaceHolder ID="phEmptyCart" runat="server" Visible="false">
    <div class="card border-0 shadow-sm my-4">
      <div class="card-body text-center">
        <h5 class="mb-2">Your cart is empty</h5>
        <p class="text-muted mb-3">Add some items before proceeding to checkout.</p>
        <a href="<%= ResolveUrl("~/Catalog.aspx") %>" class="btn btn-primary">
          <i class="fa fa-shopping-bag me-1"></i> Go to Shop
        </a>
      </div>
    </div>
  </asp:PlaceHolder>

  <asp:PlaceHolder ID="phCheckout" runat="server" Visible="false">
    <div class="row g-4 my-3">
      <div class="col-lg-7">
        <div class="card border-0 shadow-sm mb-4">
          <div class="card-header bg-dark text-white"><strong>Shipping Details</strong></div>
          <div class="card-body">
            <div class="row g-3">
              <div class="col-md-6">
                <label class="form-label">Recipient Name <span class="text-danger">*</span></label>
                <input id="txtShipName" runat="server" type="text" class="form-control" maxlength="255" />
              </div>
              <div class="col-md-6">
                <label class="form-label">Phone</label>
                <input id="txtShipPhone" runat="server" type="text" class="form-control" maxlength="50" />
              </div>
              <div class="col-12">
                <label class="form-label">Address <span class="text-danger">*</span></label>
                <textarea id="txtAddress" runat="server" class="form-control" rows="3"></textarea>
              </div>
              <div class="col-md-6">
                <label class="form-label">Township</label>
                <input id="txtTownship" runat="server" type="text" class="form-control" maxlength="255" />
              </div>
              <div class="col-md-6">
                <label class="form-label">Postal Code</label>
                <input id="txtPostal" runat="server" type="text" class="form-control" maxlength="20" />
              </div>
              <div class="col-md-6">
                <label class="form-label">City</label>
                <input id="txtCity" runat="server" type="text" class="form-control" maxlength="100" />
              </div>
              <div class="col-md-6">
                <label class="form-label">State</label>
                <input id="txtState" runat="server" type="text" class="form-control" maxlength="100" />
              </div>
              <div class="col-md-6">
                <label class="form-label">Country <span class="text-danger">*</span></label>
                <input id="txtCountry" runat="server" type="text" class="form-control" maxlength="100" />
              </div>
            </div>
          </div>
        </div>

        <div class="card border-0 shadow-sm">
          <div class="card-header bg-dark text-white"><strong>Payment Method</strong></div>
          <div class="card-body">
            <asp:RadioButtonList ID="rblPayment" runat="server"
                                 RepeatDirection="Vertical" RepeatLayout="Table"
                                 CssClass="table w-100" />
            <small class="text-muted d-block">Selected method will be saved into <code>orders.payment</code>.</small>
          </div>
        </div>
      </div>

      <div class="col-lg-5">
        <div class="card border-0 shadow-sm mb-4">
          <div class="card-header bg-dark text-white"><strong>Order Summary</strong></div>
          <div class="card-body">
            <asp:Literal ID="litCartTable" runat="server"></asp:Literal>
            <hr />
            <div class="d-flex justify-content-between">
              <span class="text-muted">Items</span>
              <strong><asp:Literal ID="litItemsCount" runat="server" /></strong>
            </div>
            <div class="d-flex justify-content-between">
              <span class="text-muted">Subtotal</span>
              <strong>RM <asp:Literal ID="litSubtotal" runat="server" /></strong>
            </div>
          </div>
        </div>

        <div class="card border-0 shadow-sm">
          <div class="card-body">
            <asp:Button ID="btnPlaceOrder" runat="server"
                        Text="Place Order"
                        CssClass="btn btn-primary btn-lg w-100"
                        OnClick="btnPlaceOrder_Click"
                        UseSubmitBehavior="false" />
            <small class="text-muted d-block mt-2">Status will be <code>pending</code> until processed.</small>
          </div>
        </div>
      </div>
    </div>
  </asp:PlaceHolder>

</asp:Content>
