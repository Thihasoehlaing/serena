using System;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace serena.Admin
{
    public partial class Dashboard : Page
    {
        protected override void OnLoad(EventArgs e)
        {
            base.OnLoad(e);
            if (IsPostBack) return;

            // find literals without needing a designer file
            var litOrdersToday = Find<Literal>("litOrdersToday");
            var litRevenueToday = Find<Literal>("litRevenueToday");
            var litPending = Find<Literal>("litPending");
            var litDelivering = Find<Literal>("litDelivering");
            var litLatestOrders = Find<Literal>("litLatestOrders");
            var litLowStock = Find<Literal>("litLowStock");

            // 1) KPIs
            DateTime today = DateTime.Today;

            int ordersToday = Db.Scalar<int>(
                "SELECT COUNT(*) FROM orders WHERE CONVERT(date, order_date)=CONVERT(date, @d) AND status <> 'cancel'",
                Db.P("@d", today, SqlDbType.DateTime2));

            decimal revenueToday = Db.Scalar<decimal>(
                "SELECT ISNULL(SUM(total_amount),0) FROM orders WHERE CONVERT(date, order_date)=CONVERT(date, @d) AND status <> 'cancel'",
                Db.P("@d", today, SqlDbType.DateTime2));

            int pending = Db.Scalar<int>("SELECT COUNT(*) FROM orders WHERE status='pending'");
            int delivering = Db.Scalar<int>("SELECT COUNT(*) FROM orders WHERE status='delivering'");

            if (litOrdersToday != null) litOrdersToday.Text = ordersToday.ToString();
            if (litRevenueToday != null) litRevenueToday.Text = "RM " + revenueToday.ToString("N2");
            if (litPending != null) litPending.Text = pending.ToString();
            if (litDelivering != null) litDelivering.Text = delivering.ToString();

            // 2) Latest orders
            var latest = Db.Query(@"
SELECT TOP 5 o.id, o.order_code, o.order_date, o.status, o.total_amount,
       m.full_name
FROM orders o
LEFT JOIN members m ON m.id = o.member_id
ORDER BY o.order_date DESC;");

            if (litLatestOrders != null)
            {
                var sb = new StringBuilder();
                if (latest.Rows.Count == 0)
                {
                    sb.Append("<tr><td colspan='6' class='text-center text-muted py-3'>No orders yet.</td></tr>");
                }
                else
                {
                    foreach (DataRow r in latest.Rows)
                    {
                        string code = Html(r["order_code"]);
                        string name = Html(r["full_name"]);
                        string date = Convert.ToDateTime(r["order_date"]).ToString("yyyy-MM-dd HH:mm");
                        string status = Html(Convert.ToString(r["status"]));
                        string amt = "RM " + Convert.ToDecimal(r["total_amount"]).ToString("N2");

                        sb.Append("<tr>");
                        sb.Append("<td>").Append(code).Append("</td>");
                        sb.Append("<td>").Append(string.IsNullOrEmpty(name) ? "-" : name).Append("</td>");
                        sb.Append("<td>").Append(date).Append("</td>");
                        sb.Append("<td class='text-end'>").Append(amt).Append("</td>");
                        sb.Append("<td><span class='badge text-bg-secondary'>").Append(status).Append("</span></td>");
                        sb.Append("<td class='text-end'>");
                        sb.Append("<a class='btn btn-sm btn-outline-primary' href='")
                          .Append(ResolveUrl("~/Admin/OrderView.aspx?id=" + r["id"]))
                          .Append("'>View</a>");
                        sb.Append("</td>");
                        sb.Append("</tr>");
                    }
                }
                litLatestOrders.Text = sb.ToString();
            }

            // 3) Low stock
            var low = Db.Query(@"
SELECT TOP 5 id, name, stock
FROM products
WHERE stock <= 5
ORDER BY stock ASC, name ASC;");

            if (litLowStock != null)
            {
                var sb = new StringBuilder();
                if (low.Rows.Count == 0)
                {
                    sb.Append("<tr><td colspan='3' class='text-center text-muted py-3'>All good.</td></tr>");
                }
                else
                {
                    foreach (DataRow r in low.Rows)
                    {
                        string name = Html(r["name"]);
                        int stock = Convert.ToInt32(r["stock"]);
                        sb.Append("<tr>");
                        sb.Append("<td>").Append(name).Append("</td>");
                        sb.Append("<td class='text-end'>").Append(stock).Append("</td>");
                        sb.Append("<td class='text-end'>");
                        sb.Append("<a class='btn btn-sm btn-outline-secondary' href='")
                          .Append(ResolveUrl("~/Admin/Products.aspx?edit=" + r["id"]))
                          .Append("'>Edit</a>");
                        sb.Append("</td>");
                        sb.Append("</tr>");
                    }
                }
                litLowStock.Text = sb.ToString();
            }
        }

        // helpers
        private T Find<T>(string id) where T : Control
        {
            var ph = Master.FindControl("MainContent");
            return ph != null ? FindControlRecursive<T>(ph, id) : null;
        }

        private static T FindControlRecursive<T>(Control root, string id) where T : Control
        {
            if (root == null) return null;
            var c = root.FindControl(id) as T;
            if (c != null) return c;
            foreach (Control child in root.Controls)
            {
                var found = FindControlRecursive<T>(child, id);
                if (found != null) return found;
            }
            return null;
        }

        private static string Html(object o)
        {
            return System.Web.HttpUtility.HtmlEncode(Convert.ToString(o) ?? "");
        }
    }
}
