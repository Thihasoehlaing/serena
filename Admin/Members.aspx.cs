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
    public partial class MembersPage : Page
    {
        private const int PAGE_SIZE = 10;

        protected override void OnLoad(EventArgs e)
        {
            base.OnLoad(e);

            if (!IsPostBack)
            {
                // seed filter controls from query
                SetText("txtName", Request.QueryString["q"]);
                SetText("dtFrom", Request.QueryString["from"]);
                SetText("dtTo", Request.QueryString["to"]);

                BindTable();
            }
        }

        // ---------- Events ----------
        protected void btnFilter_Click(object sender, EventArgs e)
        {
            string q = GetText("txtName");
            string from = GetText("dtFrom");
            string to = GetText("dtTo");

            var qs = HttpUtility.ParseQueryString(string.Empty);
            if (!string.IsNullOrWhiteSpace(q)) qs["q"] = q;
            if (!string.IsNullOrWhiteSpace(from)) qs["from"] = from;
            if (!string.IsNullOrWhiteSpace(to)) qs["to"] = to;
            qs["page"] = "1";

            Response.Redirect("~/Admin/Members.aspx" + (qs.Count > 0 ? "?" + qs.ToString() : ""));
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/Members.aspx");
        }

        // ---------- Main bind ----------
        private void BindTable()
        {
            var lit = Find<Literal>("litRows");
            var litTotal = Find<Literal>("litTotal");
            var pager = Find<Literal>("pager");
            var lbl = Find<Label>("lblMsg");
            if (lit == null) return;

            try
            {
                string q = Request.QueryString["q"];
                string fromStr = Request.QueryString["from"];
                string toStr = Request.QueryString["to"];

                int page = 1;
                int.TryParse(Request.QueryString["page"], out page);
                if (page < 1) page = 1;

                // WHERE (fresh param list for each query)
                List<SqlParameter> countParams;
                string where = BuildWhere(q, fromStr, toStr, out countParams);

                // Count (filtered)
                int total = Db.Scalar<int>("SELECT COUNT(*) FROM members m" + where, countParams.ToArray());
                if (litTotal != null)
                    litTotal.Text = "Total Members: <strong>" + total.ToString("N0") + "</strong>";

                int pageCount = Math.Max(1, (int)Math.Ceiling(total / (double)PAGE_SIZE));
                if (page > pageCount) page = pageCount;
                int offset = (page - 1) * PAGE_SIZE;

                // Data params (new list)
                List<SqlParameter> dataParams;
                BuildWhere(q, fromStr, toStr, out dataParams);
                dataParams.Add(Db.P("@offset", offset));
                dataParams.Add(Db.P("@limit", PAGE_SIZE));

                var sql = new StringBuilder(@"
SELECT m.id, m.full_name, m.email, m.phone, m.created_at
FROM members m");
                sql.Append(where);
                sql.Append(" ORDER BY m.created_at DESC");
                sql.Append(@"
 OFFSET @offset ROWS FETCH NEXT @limit ROWS ONLY;");

                var dt = Db.Query(sql.ToString(), dataParams.ToArray());

                var sb = new StringBuilder();
                if (dt.Rows.Count == 0)
                {
                    sb.Append("<tr><td colspan='5' class='text-center text-muted py-3'>No members found.</td></tr>");
                }
                else
                {
                    int i = offset;
                    foreach (DataRow r in dt.Rows)
                    {
                        i++;
                        string fullName = Html(r["full_name"]);
                        string email = Html(r["email"]);
                        string phone = Html(r["phone"]);
                        DateTime created = Convert.ToDateTime(r["created_at"]);
                        string createdStr = created.ToString("yyyy-MM-dd HH:mm");

                        sb.Append("<tr>");
                        sb.Append("<td>").Append(i).Append("</td>");
                        sb.Append("<td>").Append(fullName).Append("</td>");
                        sb.Append("<td>").Append(email).Append("</td>");
                        sb.Append("<td>").Append(string.IsNullOrEmpty(phone) ? "-" : phone).Append("</td>");
                        sb.Append("<td>").Append(createdStr).Append("</td>");
                        sb.Append("</tr>");
                    }
                }
                lit.Text = sb.ToString();

                if (pager != null)
                    pager.Text = BuildPager(total, page, pageCount, q, fromStr, toStr);
            }
            catch (Exception ex)
            {
                Show(lbl, "Error: " + Server.HtmlEncode(ex.Message), false);
                if (lit != null) lit.Text = "<tr><td colspan='5' class='text-center text-danger py-3'>Failed to load members.</td></tr>";
                if (pager != null) pager.Text = "";
            }
        }

        // ---------- WHERE helper ----------
        private static string BuildWhere(string q, string fromStr, string toStr, out List<SqlParameter> parms)
        {
            parms = new List<SqlParameter>();
            var sb = new StringBuilder(" WHERE 1=1 ");

            // Name filter: FULL NAME ONLY
            if (!string.IsNullOrWhiteSpace(q))
            {
                sb.Append(" AND m.full_name LIKE @q ");
                parms.Add(Db.P("@q", "%" + q + "%"));
            }

            // Date range (created_at)
            DateTime fromDt;
            if (TryParseDate(fromStr, out fromDt))
            {
                fromDt = fromDt.Date; // start of day inclusive
                sb.Append(" AND m.created_at >= @from ");
                parms.Add(Db.P("@from", fromDt));
            }

            DateTime toDt;
            if (TryParseDate(toStr, out toDt))
            {
                // exclusive upper bound: next day at 00:00
                DateTime toExclusive = toDt.Date.AddDays(1);
                sb.Append(" AND m.created_at < @to ");
                parms.Add(Db.P("@to", toExclusive));
            }

            return sb.ToString();
        }

        // ---------- UI helpers ----------
        private static string BuildPager(int total, int page, int pageCount, string q, string from, string to)
        {
            var sb = new StringBuilder();
            sb.Append("<nav aria-label='Members pagination'><ul class='pagination pagination-sm mb-0'>");

            Func<int, string> url = p => BuildUrl(p, q, from, to);
            Action<bool, string, string> item = (enabled, href, inner) =>
            {
                if (!enabled) sb.Append("<li class='page-item disabled'><span class='page-link'>").Append(inner).Append("</span></li>");
                else sb.Append("<li class='page-item'><a class='page-link' href='").Append(href).Append("'>").Append(inner).Append("</a></li>");
            };

            bool hasPrev = page > 1;
            item(hasPrev, hasPrev ? url(1) : "#", "<i class='fa fa-angle-double-left' aria-hidden='true'></i>");
            item(hasPrev, hasPrev ? url(page - 1) : "#", "<i class='fa fa-angle-left' aria-hidden='true'></i>");

            const int window = 7;
            int start = Math.Max(1, page - (window / 2));
            int end = Math.Min(pageCount, start + window - 1);
            if (end - start + 1 < window) start = Math.Max(1, end - window + 1);

            for (int p = start; p <= end; p++)
            {
                if (p == page)
                    sb.Append("<li class='page-item active' aria-current='page'><span class='page-link'>").Append(p).Append("</span></li>");
                else
                    sb.Append("<li class='page-item'><a class='page-link' href='").Append(url(p)).Append("'>").Append(p).Append("</a></li>");
            }

            bool hasNext = page < pageCount;
            item(hasNext, hasNext ? url(page + 1) : "#", "<i class='fa fa-angle-right' aria-hidden='true'></i>");
            item(hasNext, hasNext ? url(pageCount) : "#", "<i class='fa fa-angle-double-right' aria-hidden='true'></i>");

            sb.Append("</ul></nav>");
            return sb.ToString();
        }

        private static string BuildUrl(int p, string q, string from, string to)
        {
            var qs = HttpUtility.ParseQueryString(string.Empty);
            qs["page"] = p.ToString();
            if (!string.IsNullOrWhiteSpace(q)) qs["q"] = q;
            if (!string.IsNullOrWhiteSpace(from)) qs["from"] = from;
            if (!string.IsNullOrWhiteSpace(to)) qs["to"] = to;
            return "Members.aspx" + (qs.Count > 0 ? "?" + qs.ToString() : "");
        }

        // ---------- Generic helpers (designer-free) ----------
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

        private static void SetText(string id, string v)
        {
            // no-op here because we don't have direct access to controls by ID without Find; keep for consistency if you used before
        }

        private string GetText(string id)
        {
            var t = Find<TextBox>(id);
            return t != null ? t.Text.Trim() : "";
        }

        private static string Html(object o)
        {
            return HttpUtility.HtmlEncode(Convert.ToString(o) ?? "");
        }

        private static bool TryParseDate(string s, out DateTime d)
        {
            d = DateTime.MinValue;
            if (string.IsNullOrWhiteSpace(s)) return false;

            // Try common date formats first (HTML5 date input is yyyy-MM-dd)
            DateTime x;
            if (DateTime.TryParseExact(s, "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out x))
            {
                d = x;
                return true;
            }

            if (DateTime.TryParse(s, CultureInfo.InvariantCulture, DateTimeStyles.None, out x))
            {
                d = x;
                return true;
            }
            return false;
        }

        private void Show(Label lbl, string msg, bool ok)
        {
            if (lbl == null) return;
            lbl.Text = Server.HtmlEncode(msg);
            lbl.CssClass = ok ? "alert alert-success" : "alert alert-danger";
        }
    }
}
