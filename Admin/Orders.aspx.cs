using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace serena.Admin
{
    public partial class OrdersPage : Page
    {
        private const int PAGE_SIZE = 10;

        protected override void OnLoad(EventArgs e)
        {
            base.OnLoad(e);

            if (!IsPostBack)
            {
                SetText("txtCode", Request.QueryString["code"]);
                SetText("txtName", Request.QueryString["name"]);
                SetText("txtFrom", Request.QueryString["from"]);
                SetText("txtTo", Request.QueryString["to"]);

                BindAll();
            }
        }

        // ---- Events ----
        protected void btnFilter_Click(object sender, EventArgs e)
        {
            string code = GetText("txtCode");
            string name = GetText("txtName");
            string from = GetText("txtFrom");
            string to = GetText("txtTo");
            string status = Convert.ToString(Request.QueryString["status"]); // keep selected pill

            var qs = HttpUtility.ParseQueryString(string.Empty);
            if (!string.IsNullOrWhiteSpace(code)) qs["code"] = code;
            if (!string.IsNullOrWhiteSpace(name)) qs["name"] = name;
            if (!string.IsNullOrWhiteSpace(from)) qs["from"] = from;
            if (!string.IsNullOrWhiteSpace(to)) qs["to"] = to;
            if (!string.IsNullOrWhiteSpace(status)) qs["status"] = status;
            qs["page"] = "1";

            Response.Redirect("~/Admin/Orders.aspx" + (qs.Count > 0 ? "?" + qs.ToString() : ""));
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/Orders.aspx");
        }

        // ---- Main bind ----
        private void BindAll()
        {
            var litRows = Find<Literal>("litRows");
            var litTotal = Find<Literal>("litTotal");
            var litPills = Find<Literal>("litStatusPills");
            var pagerLit = Find<Literal>("pager");
            var lbl = Find<Label>("lblMsg");
            if (litRows == null) return;

            try
            {
                string code = Request.QueryString["code"];
                string name = Request.QueryString["name"];
                string fromStr = Request.QueryString["from"];
                string toStr = Request.QueryString["to"];
                string status = (Request.QueryString["status"] ?? "").ToLowerInvariant();

                int page = 1;
                int.TryParse(Request.QueryString["page"], out page);
                if (page < 1) page = 1;

                // Base WHERE & params
                List<SqlParameter> baseParams;
                string baseWhere = BuildBaseWhere(code, name, fromStr, toStr, out baseParams);

                // Total (clone params to avoid reuse issue)
                int total = Db.Scalar<int>("SELECT COUNT(*) FROM orders o" + baseWhere, CloneParams(baseParams));
                if (litTotal != null) litTotal.Text = "Total Orders: <strong>" + total.ToString("N0") + "</strong>";

                // Status counts (clone again)
                var counts = LoadStatusCounts(baseWhere, baseParams);
                if (litPills != null) litPills.Text = BuildStatusPills(counts, status, code, name, fromStr, toStr);

                // List WHERE (fresh params)
                List<SqlParameter> listParams;
                string where = BuildBaseWhere(code, name, fromStr, toStr, out listParams);
                if (!string.IsNullOrEmpty(status))
                {
                    where += " AND LOWER(COALESCE(o.status,'')) = @st ";
                    listParams.Add(Db.P("@st", status));
                }

                int filtered = Db.Scalar<int>("SELECT COUNT(*) FROM orders o" + where, listParams.ToArray());

                int pageCount = Math.Max(1, (int)Math.Ceiling(filtered / (double)PAGE_SIZE));
                if (page > pageCount) page = pageCount;
                int offset = (page - 1) * PAGE_SIZE;

                // Data params (fresh again)
                List<SqlParameter> dataParams;
                string where2 = BuildBaseWhere(code, name, fromStr, toStr, out dataParams);
                if (!string.IsNullOrEmpty(status))
                {
                    where2 += " AND LOWER(COALESCE(o.status,'')) = @st ";
                    dataParams.Add(Db.P("@st", status));
                }
                dataParams.Add(Db.P("@offset", offset));
                dataParams.Add(Db.P("@limit", PAGE_SIZE));

                var sql = new StringBuilder(@"
SELECT 
  o.id,
  o.order_code,
  o.total_amount,
  o.payment,
  o.status,
  o.order_date,
  o.ship_name,
  o.ship_phone,
  m.full_name,
  m.email
FROM orders o
LEFT JOIN members m ON m.id = o.member_id");
                sql.Append(where2);
                sql.Append(" ORDER BY o.order_date DESC");
                sql.Append(@"
 OFFSET @offset ROWS FETCH NEXT @limit ROWS ONLY;");

                var dt = Db.Query(sql.ToString(), dataParams.ToArray());

                var sb = new StringBuilder();
                if (dt.Rows.Count == 0)
                {
                    sb.Append("<tr><td colspan='8' class='text-center text-muted py-3'>No orders found.</td></tr>");
                }
                else
                {
                    int i = offset;
                    for (int rix = 0; rix < dt.Rows.Count; rix++)
                    {
                        DataRow r = dt.Rows[rix];
                        i++;

                        int id = Convert.ToInt32(r["id"]);
                        string codeVal = Html(r["order_code"]);
                        string shipName = Html(r["ship_name"]);
                        string fullName = Html(r["full_name"]);
                        string email = Html(r["email"]);
                        string phone = Html(r["ship_phone"]);
                        string cust = !string.IsNullOrEmpty(shipName) ? shipName : (!string.IsNullOrEmpty(fullName) ? fullName : "-");

                        string payment = Html(r["payment"]);

                        string st = Convert.ToString(r["status"] ?? "");
                        string dtStr = "";
                        if (r["order_date"] != DBNull.Value)
                        {
                            DateTime od = Convert.ToDateTime(r["order_date"]);
                            dtStr = od.ToString("yyyy-MM-dd HH:mm");
                        }

                        decimal totalAmt = 0m;
                        if (r["total_amount"] != DBNull.Value) totalAmt = Convert.ToDecimal(r["total_amount"]);

                        sb.Append("<tr>");
                        sb.Append("<td>").Append(i).Append("</td>");
                        sb.Append("<td>").Append(string.IsNullOrEmpty(codeVal) ? "-" : codeVal).Append("</td>");
                        sb.Append("<td>");
                        sb.Append(cust);
                        if (!string.IsNullOrEmpty(email) || !string.IsNullOrEmpty(phone))
                        {
                            sb.Append("<div class='small text-muted'>");
                            if (!string.IsNullOrEmpty(email)) sb.Append(Html(email));
                            if (!string.IsNullOrEmpty(email) && !string.IsNullOrEmpty(phone)) sb.Append(" · ");
                            if (!string.IsNullOrEmpty(phone)) sb.Append(Html(phone));
                            sb.Append("</div>");
                        }
                        sb.Append("</td>");
                        sb.Append("<td>").Append(string.IsNullOrEmpty(payment) ? "-" : payment).Append("</td>");
                        sb.Append("<td class='text-end'>RM ").Append(totalAmt.ToString("N2")).Append("</td>");
                        sb.Append("<td>").Append(RenderStatusBadge(st)).Append("</td>");
                        sb.Append("<td>").Append(dtStr).Append("</td>");
                        sb.Append("<td class='text-end'>");
                        sb.Append("<a class='btn btn-sm btn-outline-primary' href='OrderView.aspx?id=").Append(id).Append("'>View</a>");
                        sb.Append("</td>");
                        sb.Append("</tr>");
                    }
                }
                litRows.Text = sb.ToString();

                if (pagerLit != null)
                    pagerLit.Text = BuildPager(filtered, page, pageCount, code, name, status, fromStr, toStr);
            }
            catch (Exception ex)
            {
                Show(lbl, "Error: " + Server.HtmlEncode(ex.Message), false);
                litRows.Text = "<tr><td colspan='8' class='text-center text-danger py-3'>Failed to load orders.</td></tr>";
                if (pagerLit != null) pagerLit.Text = "";
            }
        }

        // Base WHERE: order_code, customer name, date range
        private static string BuildBaseWhere(string code, string name, string fromStr, string toStr, out List<SqlParameter> parms)
        {
            parms = new List<SqlParameter>();
            var sb = new StringBuilder(" WHERE 1=1 ");

            if (!string.IsNullOrWhiteSpace(code))
            {
                sb.Append(" AND o.order_code LIKE @code ");
                parms.Add(Db.P("@code", "%" + code + "%"));
            }

            if (!string.IsNullOrWhiteSpace(name))
            {
                sb.Append(" AND ( COALESCE(o.ship_name,'') LIKE @name OR EXISTS (SELECT 1 FROM members mx WHERE mx.id=o.member_id AND mx.full_name LIKE @name) ) ");
                parms.Add(Db.P("@name", "%" + name + "%"));
            }

            DateTime fromDt;
            if (TryParseDate(fromStr, out fromDt))
            {
                fromDt = fromDt.Date;
                sb.Append(" AND o.order_date >= @from ");
                parms.Add(Db.P("@from", fromDt));
            }

            DateTime toDt;
            if (TryParseDate(toStr, out toDt))
            {
                DateTime toExclusive = toDt.Date.AddDays(1);
                sb.Append(" AND o.order_date < @to ");
                parms.Add(Db.P("@to", toExclusive));
            }

            return sb.ToString();
        }

        // Clone SqlParameters to avoid "already contained" errors
        private static SqlParameter[] CloneParams(IEnumerable<SqlParameter> src)
        {
            var list = new List<SqlParameter>();
            foreach (var p in src)
            {
                var np = new SqlParameter(p.ParameterName, p.Value ?? DBNull.Value);
                list.Add(np);
            }
            return list.ToArray();
        }

        // Status counts (by status) under base filters
        private static Dictionary<string, int> LoadStatusCounts(string baseWhere, List<SqlParameter> baseParams)
        {
            var map = new Dictionary<string, int>(StringComparer.OrdinalIgnoreCase);
            var dt = Db.Query(@"
SELECT LOWER(COALESCE(o.status,'')) AS s, COUNT(*) AS c
FROM orders o
" + baseWhere + @"
GROUP BY LOWER(COALESCE(o.status,''));", CloneParams(baseParams));

            for (int i = 0; i < dt.Rows.Count; i++)
            {
                var r = dt.Rows[i];
                string s = Convert.ToString(r["s"] ?? "").Trim();
                int c = Convert.ToInt32(r["c"]);
                if (string.IsNullOrEmpty(s)) s = "unknown";
                map[s] = c;
            }
            return map;
        }

        // Status pills (order: ALL, PENDING, ACCEPTED, DELIVERING, DELIVERED, CANCELED)
        private static string BuildStatusPills(Dictionary<string, int> counts, string current, string code, string name, string from, string to)
        {
            string[] keys = new[] { "", "pending", "accepted", "delivering", "delivered", "canceled" };
            Func<string, string> label = k => string.IsNullOrEmpty(k) ? "ALL" : k.ToUpperInvariant();

            Func<string, string> url = st =>
            {
                var qs = HttpUtility.ParseQueryString(string.Empty);
                if (!string.IsNullOrWhiteSpace(code)) qs["code"] = code;
                if (!string.IsNullOrWhiteSpace(name)) qs["name"] = name;
                if (!string.IsNullOrWhiteSpace(from)) qs["from"] = from;
                if (!string.IsNullOrWhiteSpace(to)) qs["to"] = to;
                if (!string.IsNullOrEmpty(st)) qs["status"] = st;
                qs["page"] = "1";
                return "Orders.aspx" + (qs.Count > 0 ? "?" + qs.ToString() : "");
            };

            var sb = new StringBuilder();
            for (int i = 0; i < keys.Length; i++)
            {
                string k = keys[i];
                string cls = "status-pill pill-" + (string.IsNullOrEmpty(k) ? "all" : k);
                if ((string.IsNullOrEmpty(current) && string.IsNullOrEmpty(k)) ||
                    (!string.IsNullOrEmpty(current) && string.Equals(current, k, StringComparison.OrdinalIgnoreCase)))
                    cls += " active";

                int count = 0;
                if (i == 0) { foreach (var v in counts.Values) count += v; }
                else { count = counts.ContainsKey(k) ? counts[k] : 0; }

                sb.Append("<a class='").Append(cls).Append("' href='").Append(url(k)).Append("'>");
                sb.Append(label(k)).Append(" <span class='count'>").Append(count.ToString("N0")).Append("</span></a>");
            }
            return sb.ToString();
        }

        private static string RenderStatusBadge(string status)
        {
            string s = (status ?? "").Trim().ToLowerInvariant();
            if (s.Length == 0) return "<span class='badge text-bg-secondary'>UNKNOWN</span>";
            string cls = "text-bg-secondary";
            if (s == "pending") cls = "text-bg-warning";
            else if (s == "accepted") cls = "text-bg-info";
            else if (s == "delivering") cls = "text-bg-primary";
            else if (s == "delivered") cls = "text-bg-success";
            else if (s == "canceled") cls = "text-bg-danger";
            return "<span class='badge " + cls + "'>" + HttpUtility.HtmlEncode(s.ToUpperInvariant()) + "</span>";
        }

        // ---- Pager ----
        private static string BuildPager(int totalFiltered, int page, int pageCount, string code, string name, string status, string from, string to)
        {
            var sb = new StringBuilder();
            sb.Append("<nav aria-label='Orders pagination'><ul class='pagination pagination-sm mb-0'>");

            Func<int, string> url = p =>
            {
                var qs = HttpUtility.ParseQueryString(string.Empty);
                qs["page"] = p.ToString();
                if (!string.IsNullOrWhiteSpace(code)) qs["code"] = code;
                if (!string.IsNullOrWhiteSpace(name)) qs["name"] = name;
                if (!string.IsNullOrWhiteSpace(status)) qs["status"] = status;
                if (!string.IsNullOrWhiteSpace(from)) qs["from"] = from;
                if (!string.IsNullOrWhiteSpace(to)) qs["to"] = to;
                return "Orders.aspx" + (qs.Count > 0 ? "?" + qs.ToString() : "");
            };

            Action<bool, string, string> add = (enabled, href, inner) =>
            {
                if (!enabled) sb.Append("<li class='page-item disabled'><span class='page-link'>").Append(inner).Append("</span></li>");
                else sb.Append("<li class='page-item'><a class='page-link' href='").Append(href).Append("'>").Append(inner).Append("</a></li>");
            };

            bool hasPrev = page > 1;
            add(hasPrev, hasPrev ? url(1) : "#", "<i class='fa fa-angle-double-left' aria-hidden='true'></i>");
            add(hasPrev, hasPrev ? url(page - 1) : "#", "<i class='fa fa-angle-left' aria-hidden='true'></i>");

            const int window = 7;
            int start = Math.Max(1, page - (window / 2));
            int end = Math.Min(pageCount, start + window - 1);
            if (end - start + 1 < window) start = Math.Max(1, end - window + 1);

            for (int p = start; p <= end; p++)
            {
                if (p == page) sb.Append("<li class='page-item active' aria-current='page'><span class='page-link'>").Append(p).Append("</span></li>");
                else sb.Append("<li class='page-item'><a class='page-link' href='").Append(url(p)).Append("'>").Append(p).Append("</a></li>");
            }

            bool hasNext = page < pageCount;
            add(hasNext, hasNext ? url(page + 1) : "#", "<i class='fa fa-angle-right' aria-hidden='true'></i>");
            add(hasNext, hasNext ? url(pageCount) : "#", "<i class='fa fa-angle-double-right' aria-hidden='true'></i>");

            sb.Append("</ul></nav>");
            return sb.ToString();
        }

        // ---- helpers ----
        private T Find<T>(string id) where T : Control
        {
            var ph = Master.FindControl("MainContent");
            return ph != null ? FindRecursive<T>(ph, id) : null;
        }
        private static T FindRecursive<T>(Control root, string id) where T : Control
        {
            if (root == null) return null;
            var c = root.FindControl(id) as T;
            if (c != null) return c;
            foreach (Control child in root.Controls)
            {
                var f = FindRecursive<T>(child, id);
                if (f != null) return f;
            }
            return null;
        }
        private void SetText(string id, string v) { var t = Find<TextBox>(id); if (t != null) t.Text = v ?? ""; }
        private string GetText(string id) { var t = Find<TextBox>(id); return t != null ? t.Text.Trim() : ""; }
        private static string Html(object o) { return HttpUtility.HtmlEncode(Convert.ToString(o) ?? ""); }
        private static bool TryParseDate(string s, out DateTime d)
        {
            d = DateTime.MinValue;
            if (string.IsNullOrWhiteSpace(s)) return false;
            DateTime x;
            if (DateTime.TryParseExact(s, "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out x)) { d = x; return true; }
            if (DateTime.TryParse(s, CultureInfo.InvariantCulture, DateTimeStyles.None, out x)) { d = x; return true; }
            return false;
        }
        private void Show(Label lbl, string msg, bool ok) { if (lbl == null) return; lbl.Text = Server.HtmlEncode(msg); lbl.CssClass = ok ? "alert alert-success" : "alert alert-danger"; }
    }
}
