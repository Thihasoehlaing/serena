<%@ Page Language="C#" MasterPageFile="~/MasterPages/Admin.master"
    AutoEventWireup="true" CodeFile="Members.aspx.cs"
    Inherits="serena.Admin.MembersPage" %>

<asp:Content ID="t" ContentPlaceHolderID="TitleContent" runat="server">Members</asp:Content>

<asp:Content ID="m" ContentPlaceHolderID="MainContent" runat="server">
  <div class="row">
    <div class="col-lg-12">
      <!-- Top stats -->
      <div class="d-flex justify-content-between align-items-center mb-3">
        <h2 class="mb-0">Members</h2>
        <asp:Literal ID="litTopStats" runat="server" />
      </div>

      <!-- Filters -->
      <div class="card shadow-sm mb-4">
        <div class="card-header bg-white"><strong>Filter</strong></div>
        <div class="card-body">
          <div class="row g-2 align-items-end">
            <div class="col-md-4">
              <label for="txtName" class="form-label">Full name</label>
              <asp:TextBox ID="txtName" runat="server" CssClass="form-control" MaxLength="255" placeholder="Contains..." />
            </div>
            <div class="col-md-3">
              <label for="dtFrom" class="form-label">Created from</label>
              <asp:TextBox ID="dtFrom" runat="server" CssClass="form-control" TextMode="Date" />
            </div>
            <div class="col-md-3">
              <label for="dtTo" class="form-label">Created to</label>
              <asp:TextBox ID="dtTo" runat="server" CssClass="form-control" TextMode="Date" />
            </div>
            <div class="col-md-1">
              <asp:Button ID="btnFilter" runat="server" CssClass="btn btn-primary w-100" Text="Filter" OnClick="btnFilter_Click" />
            </div>
            <div class="col-md-1">
              <asp:Button ID="btnClear" runat="server" CssClass="btn btn-outline-secondary w-100" Text="Clear" OnClick="btnClear_Click" CausesValidation="false" />
            </div>
          </div>
        </div>
      </div>

      <!-- Table + Pager under table -->
      <div class="card shadow-sm">
        <div class="card-header bg-white"><strong>Members</strong></div>
        <div class="card-body p-0">
          <div class="table-responsive">
            <table class="table table-sm align-middle mb-0">
              <thead class="table-light">
                <tr>
                  <th style="width:8%">No.</th>
                  <th style="width:32%">Full name</th>
                  <th style="width:28%">Email</th>
                  <th style="width:16%">Phone</th>
                  <th style="width:16%">Created At</th>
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
</asp:Content>
