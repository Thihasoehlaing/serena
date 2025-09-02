<%@ Page Language="C#" MasterPageFile="~/MasterPages/Site.master"
    AutoEventWireup="true" CodeFile="Login.aspx.cs"
    Inherits="serena.Site.Account.LoginPage" %>

<asp:Content ID="t" ContentPlaceHolderID="TitleContent" runat="server">Login</asp:Content>

<asp:Content ID="m" ContentPlaceHolderID="MainContent" runat="server">
  <div class="container min-vh-60 py-4">
    <div class="row justify-content-center">
      <div class="col-md-6 col-lg-5">
        <div class="card shadow-sm border-0">
          <div class="card-header"><h5 class="mb-0">Member Login</h5></div>
          <div class="card-body">
            <asp:Label ID="lblMessage" runat="server" CssClass="text-danger d-block mb-2" />
            <div class="mb-3">
              <label for="txtUser" class="form-label">Username</label>
              <asp:TextBox ID="txtUser" runat="server" CssClass="form-control" />
            </div>
            <div class="mb-3">
              <label for="txtPassword" class="form-label">Password</label>
              <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" />
            </div>
            <div class="d-grid gap-2">
              <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn btn-primary" OnClick="btnLogin_Click" />
            </div>
            <hr />
            <div class="small">
              New here?
              <a href="~/Account/Register.aspx" runat="server">Create an account</a>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</asp:Content>
