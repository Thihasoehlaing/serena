<%@ Page Language="C#" MasterPageFile="~/MasterPages/Admin.master"
    AutoEventWireup="true" CodeFile="Reports.aspx.cs"
    Inherits="serena.Admin.ReportsPage" %>

<asp:Content ID="t" ContentPlaceHolderID="TitleContent" runat="server">Reports</asp:Content>

<asp:Content ID="m" ContentPlaceHolderID="MainContent" runat="server">
  <style>
    .section-title i { color:#6c757d; }
    .kv .k { color:#6c757d; font-size:.85rem; text-transform:uppercase; letter-spacing:.02em; }
    .kv .v { font-weight:600; }
    .hidden { display:none !important; }
    @media print { .no-print { display:none !important; } }
  </style>


  <div class="row">
    <!-- Left tabs -->
    <div class="col-lg-3">
      <div class="card shadow-sm mb-3">
        <div class="list-group list-group-flush">
          <a id="lnkTabProduct" runat="server" href="Reports.aspx?tab=product"
             class="list-group-item list-group-item-action d-flex align-items-center">
            <i class="fa fa-cubes me-2"></i> Product Report
          </a>
          <a id="lnkTabOrder" runat="server" href="Reports.aspx?tab=order"
             class="list-group-item list-group-item-action d-flex align-items-center">
            <i class="fa fa-line-chart me-2"></i> Order Revenue Report
          </a>
        </div>
      </div>
    </div>

    <!-- Right content -->
    <div class="col-lg-9">

      <!-- PRODUCT REPORT PANEL -->
      <asp:Panel ID="panProduct" runat="server" Visible="true">
        <div class="card shadow-sm mb-4">
          <div class="card-header bg-white d-flex align-items-center justify-content-between">
            <strong class="section-title"><i class="fa fa-cubes me-2"></i>Product Stock Report</strong>
            <small class="text-muted">Generated: <asp:Literal ID="litProdGenerated" runat="server" /></small>
          </div>
          <div class="card-body">
            <div class="d-flex gap-2 mb-3 no-print">
              <asp:Button ID="btnProdGet" runat="server" CssClass="btn btn-primary" Text="Get Data" OnClick="btnProdGet_Click" />
              <asp:Button ID="btnProdPrint" runat="server" CssClass="btn btn-outline-secondary"
                          Text="Print" OnClick="btnProdPrint_Click" />
            </div>

            <div class="mb-3"><asp:Literal ID="litProdSummary" runat="server" /></div>

            <div class="table-responsive">
              <table class="table table-sm align-middle">
                <thead class="table-light">
                  <tr>
                    <th style="width:10%">No.</th>
                    <th>Product Name</th>
                    <th class="text-end" style="width:20%">Stock</th>
                  </tr>
                </thead>
                <tbody>
                  <asp:Literal ID="litProdRows" runat="server" />
                </tbody>
              </table>
            </div>
          </div>
        </div>
      </asp:Panel>

      <!-- ORDER REVENUE REPORT PANEL -->
      <asp:Panel ID="panOrder" runat="server" Visible="false">
        <div class="card shadow-sm mb-4">
          <div class="card-header bg-white d-flex align-items-center justify-content-between">
            <strong class="section-title"><i class="fa fa-line-chart me-2"></i>Order Revenue Report</strong>
            <small class="text-muted">
              Period: <asp:Literal ID="litOrderPeriod" runat="server" /> &nbsp;·&nbsp;
              Generated: <asp:Literal ID="litOrderGenerated" runat="server" />
            </small>
          </div>

          <div class="card-body">
            <!-- Filters -->
            <div class="no-print">
              <div class="row g-3 align-items-end">
                <div class="col-md-4">
                  <label class="form-label">Report Type</label>
                  <asp:RadioButtonList ID="rblType" runat="server" RepeatDirection="Horizontal" CssClass="d-flex gap-3">
                    <asp:ListItem Text="Date Range" Value="range" Selected="True" />
                    <asp:ListItem Text="Monthly" Value="monthly" />
                    <asp:ListItem Text="Yearly" Value="yearly" />
                  </asp:RadioButtonList>
                </div>
                <div class="col-md-8">
                  <div id="grpRange" runat="server" class="row g-3">
                    <div class="col-md-6">
                      <label class="form-label">From</label>
                      <asp:TextBox ID="txtFrom" runat="server" TextMode="Date" CssClass="form-control" />
                    </div>
                    <div class="col-md-6">
                      <label class="form-label">To</label>
                      <asp:TextBox ID="txtTo" runat="server" TextMode="Date" CssClass="form-control" />
                    </div>
                  </div>
                  <div id="grpMonth" runat="server" class="row g-3 hidden">
                    <div class="col-md-6">
                      <label class="form-label">Month</label>
                      <asp:TextBox ID="txtMonth" runat="server" CssClass="form-control" />
                    </div>
                  </div>
                  <div id="grpYear" runat="server" class="row g-3 hidden">
                    <div class="col-md-6">
                      <label class="form-label">Year</label>
                      <asp:TextBox ID="txtYear" runat="server" CssClass="form-control" />
                    </div>
                  </div>
                </div>
              </div>

              <div class="d-flex gap-2 mt-3">
                <asp:Button ID="btnOrderGet" runat="server" CssClass="btn btn-primary" Text="Get Data" OnClick="btnOrderGet_Click" />
                <asp:Button ID="btnOrderPrint" runat="server" CssClass="btn btn-outline-secondary" Text="Print" OnClick="btnOrderPrint_Click" />
              </div>
            </div>

            <div class="mt-3 mb-2">
              <asp:Literal ID="litOrderSummary" runat="server" />
            </div>

            <div class="table-responsive">
              <table class="table table-sm align-middle">
                <thead class="table-light">
                  <tr>
                    <th style="width:8%">No.</th>
                    <th style="width:20%">Order Code</th>
                    <th>Customer</th>
                    <th style="width:14%">Payment</th>
                    <th class="text-end" style="width:14%">Amount (RM)</th>
                    <th style="width:18%">Ordered Date</th>
                  </tr>
                </thead>
                <tbody>
                  <asp:Literal ID="litOrderRows" runat="server" />
                </tbody>
              </table>
            </div>
          </div>
        </div>
      </asp:Panel>
    </div>
  </div>

  <!-- Hidden iframe is created dynamically; nothing to add here -->
  <script>
      // Toggle filter groups
      (function () {
          function sync() {
              var sel = document.querySelector('input[name$="rblType"]:checked');
              var v = sel ? sel.value : 'range';
              var r = document.getElementById('<%= grpRange.ClientID %>');
          var m = document.getElementById('<%= grpMonth.ClientID %>');
        var y = document.getElementById('<%= grpYear.ClientID %>');
        if (r && m && y) {
          r.classList.toggle('hidden', v !== 'range');
          m.classList.toggle('hidden', v !== 'monthly');
          y.classList.toggle('hidden', v !== 'yearly');
        }
      }
      document.addEventListener('change', function (e) {
        if (e.target && e.target.name && e.target.name.indexOf('rblType') !== -1) sync();
      });
      // Initialize
      sync();
      // HTML5 month input for txtMonth
      (function () {
        var el = document.getElementById('<%= txtMonth.ClientID %>');
              if (el) el.setAttribute('type', 'month');
          })();
      })();

      // Print a template URL in a hidden iframe (no navigation)
      function printTemplate(url) {
          try {
              var f = document.getElementById('printFrame');
              if (!f) {
                  f = document.createElement('iframe');
                  f.id = 'printFrame';
                  f.style.position = 'fixed';
                  f.style.right = '0';
                  f.style.bottom = '0';
                  f.style.width = '0';
                  f.style.height = '0';
                  f.style.border = '0';
                  f.setAttribute('aria-hidden', 'true');
                  document.body.appendChild(f);
              }
              // Cache-bust to ensure fresh data
              var u = url + (url.indexOf('?') > -1 ? '&' : '?') + '_ts=' + new Date().getTime();
              // Let the template handle window.print() on load (as implemented)
              f.src = u;
          } catch (e) { console && console.warn && console.warn(e); }
      }
  </script>
</asp:Content>
