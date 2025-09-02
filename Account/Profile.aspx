<%@ Page Language="C#" MasterPageFile="~/MasterPages/Site.master"
    AutoEventWireup="true" CodeFile="Profile.aspx.cs"
    Inherits="serena.Site.Account.ProfilePage" %>

<asp:Content ID="t" ContentPlaceHolderID="TitleContent" runat="server">Profile</asp:Content>

<asp:Content ID="m" ContentPlaceHolderID="MainContent" runat="server">
  <div class="container py-4 text-light">

    <!-- Header -->
    <div class="card bg-dark border-secondary-subtle mb-3">
      <div class="card-body d-flex align-items-center gap-3">
        <div class="flex-grow-1">
          <div class="h5 mb-1">@<asp:Literal ID="litUsername" runat="server" /></div>
          <div class="small text-secondary">Member since <asp:Literal ID="litMemberSince" runat="server" /></div>
        </div>
        <div class="d-flex gap-2">
          <a href="~/Account/Orders/Index.aspx" runat="server" class="btn btn-outline-light btn-sm">
            <i class="fa-solid fa-box-archive me-1"></i> Orders
          </a>
          <a href="~/Account/Logout.aspx" runat="server" class="btn btn-secondary btn-sm">
            <i class="fa-solid fa-right-from-bracket me-1"></i> Logout
          </a>
        </div>
      </div>
    </div>

    <!-- Account -->
    <div class="card bg-dark border-secondary-subtle mb-3">
      <div class="card-header">Account</div>
      <div class="card-body">
        <asp:Label ID="lblAccountMsg" runat="server" CssClass="text-danger d-block mb-2" />
        <div class="row g-3">
          <div class="col-md-4">
            <label class="form-label">Username</label>
            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" ReadOnly="true" />
            <div class="form-text">Username cannot be changed.</div>
          </div>
          <div class="col-md-4">
            <label class="form-label">Full name</label>
            <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" />
          </div>
          <div class="col-md-4">
            <label class="form-label">Email</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" />
          </div>
          <div class="col-md-4">
            <label class="form-label">Phone</label>
            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" />
          </div>
        </div>
        <div class="mt-3">
          <asp:Button ID="btnSaveAccount" runat="server" Text="Save changes"
                      CssClass="btn btn-secondary" OnClick="btnSaveAccount_Click" />
        </div>
      </div>
    </div>

    <!-- Addresses (multiple) -->
    <div class="card bg-dark border-secondary-subtle mb-3">
      <div class="card-header d-flex justify-content-between align-items-center">
        <span>Addresses</span>
        <asp:Button ID="btnNewAddress" runat="server" Text="New address"
                    CssClass="btn btn-sm btn-outline-light" OnClick="btnNewAddress_Click" />
      </div>
      <div class="card-body">

        <!-- List -->
        <asp:ListView ID="lvAddresses" runat="server" OnItemCommand="lvAddresses_ItemCommand">
          <LayoutTemplate>
            <div class="row g-3">
              <asp:PlaceHolder ID="itemPlaceholder" runat="server" />
            </div>
          </LayoutTemplate>
          <ItemTemplate>
            <div class="col-12 col-md-6">
              <div class="border rounded p-3 h-100">
                <div class="d-flex justify-content-between align-items-start mb-2">
                  <span class="badge <%# Convert.ToBoolean(Eval("is_default")) ? "text-bg-success" : "text-bg-secondary" %>">
                    <%# Convert.ToBoolean(Eval("is_default")) ? "Default" : "Secondary" %>
                  </span>
                  <div class="btn-group btn-group-sm">
                    <asp:LinkButton ID="cmdEdit" runat="server" CssClass="btn btn-outline-light"
                        CommandName="EditAddr" CommandArgument='<%# Eval("id") %>'>
                      <i class="fa-regular fa-pen-to-square"></i>
                    </asp:LinkButton>
                    <asp:LinkButton ID="cmdDefault" runat="server" CssClass="btn btn-outline-light"
                        CommandName="MakeDefault" CommandArgument='<%# Eval("id") %>'
                        OnClientClick="return confirm('Set this as your default address?');">
                      <i class="fa-solid fa-star"></i>
                    </asp:LinkButton>
                    <asp:LinkButton ID="cmdDelete" runat="server" CssClass="btn btn-outline-light"
                        CommandName="DeleteAddr" CommandArgument='<%# Eval("id") %>'
                        OnClientClick="return confirm('Delete this address?');">
                      <i class="fa-regular fa-trash-can"></i>
                    </asp:LinkButton>
                  </div>
                </div>

                <div class="small text-secondary">
                  <%# Server.HtmlEncode(Convert.ToString(Eval("address"))) %><br />
                  <%# Server.HtmlEncode(Convert.ToString(Eval("township"))) %>
                  <%# string.IsNullOrWhiteSpace(Convert.ToString(Eval("postal_code"))) ? "" : " " + Server.HtmlEncode(Convert.ToString(Eval("postal_code"))) %><br />
                  <%# Server.HtmlEncode(Convert.ToString(Eval("city"))) %>, <%# Server.HtmlEncode(Convert.ToString(Eval("state"))) %><br />
                  <%# Server.HtmlEncode(Convert.ToString(Eval("country"))) %>
                </div>
              </div>
            </div>
          </ItemTemplate>
          <EmptyDataTemplate>
            <div class="text-muted">No addresses yet. Add one below.</div>
          </EmptyDataTemplate>
        </asp:ListView>

        <hr class="border-secondary my-4" />

        <!-- Editor -->
        <asp:Label ID="lblAddrMsg" runat="server" CssClass="text-danger d-block mb-2" />
        <asp:HiddenField ID="hidAddrId" runat="server" />
        <div class="row g-3">
          <div class="col-12">
            <label class="form-label">Street address</label>
            <asp:TextBox ID="txtAddr" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" />
          </div>
          <div class="col-md-6">
            <label class="form-label">Township</label>
            <asp:TextBox ID="txtTownship" runat="server" CssClass="form-control" />
          </div>
          <div class="col-md-6">
            <label class="form-label">Postal code</label>
            <asp:TextBox ID="txtPostal" runat="server" CssClass="form-control" />
          </div>
          <div class="col-md-4">
            <label class="form-label">City</label>
            <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" />
          </div>
          <div class="col-md-4">
            <label class="form-label">State</label>
            <asp:TextBox ID="txtState" runat="server" CssClass="form-control" />
          </div>
          <div class="col-md-4">
            <label class="form-label">Country</label>
            <asp:TextBox ID="txtCountry" runat="server" CssClass="form-control" />
          </div>
          <div class="col-12">
            <div class="form-check">
              <input id="chkDefault" runat="server" type="checkbox" class="form-check-input" />
              <label class="form-check-label" for="<%= chkDefault.ClientID %>">Set as default address</label>
            </div>
          </div>
        </div>
        <div class="mt-3 d-flex gap-2">
          <asp:Button ID="btnSaveAddress" runat="server" Text="Save address"
                      CssClass="btn btn-secondary" OnClick="btnSaveAddress_Click" />
          <asp:Button ID="btnCancelEdit" runat="server" Text="Cancel"
                      CssClass="btn btn-outline-secondary" OnClick="btnNewAddress_Click" />
        </div>
      </div>
    </div>

    <!-- Security -->
    <div class="card bg-dark border-secondary-subtle">
      <div class="card-header">Security</div>
      <div class="card-body">
        <asp:Label ID="lblSecMsg" runat="server" CssClass="text-danger d-block mb-2" />
        <div class="row g-3">
          <div class="col-md-4">
            <label class="form-label">Current password</label>
            <asp:TextBox ID="txtCur" runat="server" TextMode="Password" CssClass="form-control" />
          </div>
          <div class="col-md-4">
            <label class="form-label">New password</label>
            <asp:TextBox ID="txtNew" runat="server" TextMode="Password" CssClass="form-control" />
          </div>
          <div class="col-md-4">
            <label class="form-label">Confirm new password</label>
            <asp:TextBox ID="txtNew2" runat="server" TextMode="Password" CssClass="form-control" />
          </div>
        </div>
        <div class="mt-3">
          <asp:Button ID="btnChangePassword" runat="server"
                      Text="Change password" CssClass="btn btn-secondary"
                      OnClick="btnChangePassword_Click" />
        </div>
      </div>
    </div>

  </div>
</asp:Content>
