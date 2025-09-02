<%@ Page Language="C#" MasterPageFile="~/MasterPages/Site.master"
    AutoEventWireup="true" CodeFile="Feedback.aspx.cs"
    Inherits="serena.Site.FeedbackPage" %>

<asp:Content ID="t" ContentPlaceHolderID="TitleContent" runat="server">Feedback</asp:Content>

<asp:Content ID="m" ContentPlaceHolderID="MainContent" runat="server">
  <div class="mt-4 mb-4">
    <h1 class="h4 mb-3"><i class="fa-regular fa-comments me-2"></i> Feedback</h1>

    <!-- page alert -->
    <div id="alertMsg" runat="server" class="alert d-none"></div>

    <div class="row g-4">
      <!-- Form (HTML server controls) -->
      <div class="col-lg-6">
        <div class="card shadow-sm">
          <div class="card-body">
            <h2 class="h5 mb-3">Send a message</h2>

            <div class="mb-3">
              <label for="txtName" class="form-label">Your name</label>
              <input id="txtName" runat="server" type="text" maxlength="255" class="form-control" />
            </div>

            <div class="mb-3">
              <label for="txtEmail" class="form-label">Email</label>
              <input id="txtEmail" runat="server" type="email" maxlength="255" class="form-control" />
            </div>

            <div class="mb-3">
              <label for="txtTitle" class="form-label">Title</label>
              <input id="txtTitle" runat="server" type="text" maxlength="255" class="form-control" />
            </div>

            <div class="mb-3">
              <label for="txtMsg" class="form-label">Message</label>
              <textarea id="txtMsg" runat="server" rows="6" class="form-control"></textarea>
            </div>

            <button id="btnSend" runat="server" class="btn btn-secondary" onserverclick="btnSend_ServerClick">
              Send Feedback
            </button>
          </div>
        </div>
      </div>

      <!-- All feedback & replies (with filters) -->
      <div class="col-lg-6">
        <div id="phHistory" runat="server" class="card shadow-sm">
          <div class="card-body">
            <div class="d-flex align-items-baseline justify-content-between mb-2">
              <h2 class="h6 mb-0">Feedback & replies</h2>
              <span class="text-muted small">Latest first</span>
            </div>

            <!-- Filters (email removed) -->
            <div class="row g-2 align-items-end mb-3">
              <div class="col-12">
                <div class="small text-secondary mb-1">Filters</div>
              </div>
              <div class="col-sm-8">
                <label class="form-label small mb-1" for="txtFilterQ">Keyword</label>
                <input id="txtFilterQ" runat="server" type="text" class="form-control" placeholder="name / title" />
              </div>
              <div class="col-sm-4">
                <label class="form-label small mb-1" for="ddlStatus">Status</label>
                <select id="ddlStatus" runat="server" class="form-select">
                  <option value="">All</option>
                  <option value="pending">Pending</option>
                  <option value="replied">Replied</option>
                </select>
              </div>
              <div class="col-12 d-flex gap-2">
                <button id="btnApplyFilter" runat="server" class="btn btn-secondary" onserverclick="btnApplyFilter_ServerClick">
                  Apply
                </button>
                <button id="btnClearFilter" runat="server" class="btn btn-outline-secondary" onserverclick="btnClearFilter_ServerClick">
                  Clear
                </button>
              </div>
            </div>

            <div id="litList" runat="server"></div>

            <!-- pagination -->
            <div id="pager" runat="server" class="mt-3"></div>
          </div>
        </div>

        <div id="phGuestNote" runat="server" class="d-none"></div>
      </div>
    </div>
  </div>
</asp:Content>
