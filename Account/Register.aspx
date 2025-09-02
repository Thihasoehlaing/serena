<%@ Page Language="C#" MasterPageFile="~/MasterPages/Site.master"
    AutoEventWireup="true" CodeFile="Register.aspx.cs"
    Inherits="serena.Site.Account.RegisterPage" %>

<asp:Content ID="t" ContentPlaceHolderID="TitleContent" runat="server">Register</asp:Content>

<asp:Content ID="m" ContentPlaceHolderID="MainContent" runat="server">
  <div class="container py-4">
    <div class="row justify-content-center">
      <div class="col-md-7 col-lg-6">
        <div class="card shadow-sm border-0">
          <div class="card-header"><h5 class="mb-0">Create Account</h5></div>
          <div class="card-body">

            <asp:Label ID="lblMessage" runat="server" CssClass="text-danger d-block mb-2" />

            <div class="mb-3">
              <label for="txtUsername" class="form-label">Username</label>
              <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control"
                           AutoPostBack="true" OnTextChanged="txtUsername_TextChanged" />
              <asp:Label ID="lblUserCheck" runat="server" CssClass="small"></asp:Label>
              <div class="form-text text-light">3–20 characters: letters, numbers, _ or -</div>
            </div>

            <div class="mb-3">
              <label for="txtName" class="form-label">Full Name</label>
              <asp:TextBox ID="txtName" runat="server" CssClass="form-control" />
            </div>

            <div class="mb-3">
              <label for="txtEmail" class="form-label">Email</label>
              <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="you@example.com" />
            </div>

            <div class="mb-3">
              <label for="txtPassword" class="form-label">Password</label>
              <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" />
              <div class="form-text text-light">At least 6 characters.</div>
            </div>

            <div class="mb-3">
              <label for="txtConfirm" class="form-label">Confirm Password</label>
              <asp:TextBox ID="txtConfirm" runat="server" TextMode="Password" CssClass="form-control" />
            </div>

            <div class="d-grid gap-2">
              <asp:Button ID="btnRegister" runat="server" Text="Create Account" CssClass="btn btn-primary" OnClick="btnRegister_Click" />
            </div>

            <hr />
            <div class="small">
              Already have an account?
              <a href="~/Account/Login.aspx" runat="server">Login</a>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</asp:Content>
