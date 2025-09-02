<%@ Page Language="C#" MasterPageFile="~/MasterPages/Admin.master"
    AutoEventWireup="true" CodeFile="Profile.aspx.cs"
    Inherits="serena.Admin.AdminProfilePage " %>

<asp:Content ID="t" ContentPlaceHolderID="TitleContent" runat="server">My Profile</asp:Content>

<asp:Content ID="m" ContentPlaceHolderID="MainContent" runat="server">
  <div class="row">
    <div class="col-lg-7">
      <!-- Profile -->
      <div class="card shadow-sm">
        <div class="card-header bg-white"><strong>Profile</strong></div>
        <div class="card-body">
          <asp:Label ID="lblInfo" runat="server" CssClass="alert d-none" EnableViewState="false"></asp:Label>

          <div class="mb-3">
            <label class="form-label">Username</label>
            <div class="form-control-plaintext"><asp:Literal ID="litUser" runat="server" /></div>
          </div>

          <div class="mb-3">
            <label class="form-label">Role</label>
            <div class="form-control-plaintext"><asp:Literal ID="litRole" runat="server" /></div>
          </div>

          <div class="mb-3">
            <label for="txtFull" class="form-label">Full name</label>
            <asp:TextBox ID="txtFull" runat="server" CssClass="form-control" MaxLength="255" />
          </div>

          <div class="d-grid">
            <asp:Button ID="btnSaveProfile" runat="server" CssClass="btn btn-primary"
                        Text="Save Profile" OnClick="btnSaveProfile_Click" />
          </div>
        </div>
      </div>

      <!-- Change password -->
      <div class="card shadow-sm mt-4">
        <div class="card-header bg-white"><strong>Change Password</strong></div>
        <div class="card-body">
          <asp:Label ID="lblPwd" runat="server" CssClass="alert d-none" EnableViewState="false"></asp:Label>

          <div class="mb-3">
            <label for="txtOld" class="form-label">Current password</label>
            <asp:TextBox ID="txtOld" runat="server" TextMode="Password" CssClass="form-control" MaxLength="255" />
          </div>

          <div class="mb-3">
            <label for="txtNew" class="form-label">New password</label>
            <asp:TextBox ID="txtNew" runat="server" TextMode="Password" CssClass="form-control" MaxLength="255" />
          </div>

          <div class="mb-3">
            <label for="txtConfirm" class="form-label">Confirm new password</label>
            <asp:TextBox ID="txtConfirm" runat="server" TextMode="Password" CssClass="form-control" MaxLength="255" />
          </div>

          <div class="d-grid">
            <asp:Button ID="btnChangePwd" runat="server" CssClass="btn btn-outline-primary"
                        Text="Change Password" OnClick="btnChangePwd_Click" />
          </div>
        </div>
      </div>
    </div>
  </div>

  <script>
      (function () {
          function unhide(id) { var el = document.getElementById(id); if (el && el.textContent.trim()) el.classList.remove('d-none'); }
          unhide('<%= lblInfo.ClientID %>'); unhide('<%= lblPwd.ClientID %>');
      })();
  </script>
</asp:Content>
