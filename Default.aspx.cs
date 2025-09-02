using System;
using System.Collections.Generic;
using System.Data;
using System.Text;
using System.Web;
using System.Web.UI;

namespace serena.Site
{
    public partial class HomePage : Page
    {
        protected override void OnLoad(EventArgs e)
        {
            base.OnLoad(e);

            // --- handle add-to-cart via querystring: /Default.aspx?add=15&qty=1 ---
            int addId;
            if (int.TryParse(Request.QueryString["add"], out addId) && addId > 0)
            {
                int qty = 1;
                int tmp;
                if (int.TryParse(Request.QueryString["qty"], out tmp) && tmp > 0) qty = tmp;

                AddToCart(addId, qty);

                // redirect to clean URL to avoid repeat adds on refresh
                Response.Redirect(Abs("~/Default.aspx"), false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            if (!IsPostBack)
            {
                BindNewArrivals();
                BindTopPicks();
            }
        }

        // ---------- Sections ----------
        private void BindNewArrivals()
        {
            var dt = Db.Query(@"
SELECT TOP 8 p.id, p.name, p.price, p.image, p.stock, c.name AS category_name
FROM products p
LEFT JOIN categories c ON c.id = p.category_id
WHERE p.is_show = 1
ORDER BY p.created_at DESC, p.id DESC;");

            litNew.Text = BuildProductGrid(dt);
        }

        private void BindTopPicks()
        {
            var dt = Db.Query(@"
SELECT TOP 8 p.id, p.name, p.price, p.image, p.stock, c.name AS category_name
FROM products p
LEFT JOIN categories c ON c.id = p.category_id
WHERE p.is_show = 1
ORDER BY NEWID();");

            litTop.Text = BuildProductGrid(dt);
        }

        // ---------- Helpers ----------
        private string BuildProductGrid(DataTable dt)
        {
            var sb = new StringBuilder();

            if (dt.Rows.Count == 0)
                return "<div class='alert alert-info mb-0'>No products found.</div>";

            sb.Append("<div class='row g-3'>");
            foreach (DataRow r in dt.Rows)
            {
                int id = Convert.ToInt32(r["id"]);
                string name = Html(r["name"]);
                string cat = Html(r["category_name"]);
                decimal price = Convert.ToDecimal(r["price"]);
                int stock = Convert.ToInt32(r["stock"]);
                string imgUrl = GetProductImageUrl(Convert.ToString(r["image"]));

                sb.Append("<div class='col-12 col-sm-6 col-lg-3'>");
                sb.Append("  <div class='card h-100 shadow-lg border-0'>");

                sb.Append("    <img class='card-img-top' src='")
                  .Append(Html(imgUrl)).Append("' alt='").Append(name)
                  .Append("' onerror=\"this.onerror=null;this.src='https://via.placeholder.com/600x400?text=No+Image';\"/>");

                sb.Append("    <div class='card-body d-flex flex-column'>");
                sb.Append("      <div class='small text-muted mb-1'>").Append(string.IsNullOrEmpty(cat) ? "&nbsp;" : cat).Append("</div>");
                sb.Append("      <h3 class='h6 card-title mb-2'>").Append(name).Append("</h3>");
                sb.Append("      <div class='mt-auto d-flex align-items-center justify-content-between'>");
                sb.Append("        <span class='fw-semibold'>RM ").Append(price.ToString("N2")).Append("</span>");

                // View + Add to Cart (adds 1 via querystring)
                sb.Append("        <div class='btn-group'>");
                sb.Append("          <a class='btn btn-sm btn-outline-light' href='").Append(Abs("~/Product.aspx?id=" + id)).Append("'>View</a>");
                sb.Append("          <a class='btn btn-sm btn-secondary' href='").Append(Abs("~/Default.aspx?add=" + id + "&qty=1")).Append("'")
                  .Append(stock > 0 ? "" : " aria-disabled='true' tabindex='-1'") // disable-ish if out of stock
                  .Append(" title='Add to cart'><i class='fa-solid fa-cart-plus'></i></a>");
                sb.Append("        </div>");

                sb.Append("      </div>");
                if (stock <= 0)
                    sb.Append("      <span class='badge text-bg-secondary mt-2'>Sold Out</span>");
                sb.Append("    </div>");

                sb.Append("  </div>");
                sb.Append("</div>");
            }
            sb.Append("</div>");
            return sb.ToString();
        }

        // --- Cart helpers (session-based) ---
        private void AddToCart(int productId, int qty)
        {
            if (qty < 1) qty = 1;
            var cart = GetCart();
            if (cart.ContainsKey(productId))
                cart[productId] += qty;
            else
                cart[productId] = qty;
            SaveCart(cart);
        }

        private Dictionary<int, int> GetCart()
        {
            const string key = "CART_DICT";
            if (Session[key] == null)
                Session[key] = new Dictionary<int, int>();
            return (Dictionary<int, int>)Session[key];
        }

        private void SaveCart(Dictionary<int, int> cart)
        {
            Session["CART_DICT"] = cart;
        }

        private string GetProductImageUrl(string dbValue)
        {
            if (!string.IsNullOrWhiteSpace(dbValue))
            {
                string rel = dbValue.TrimStart('~', '/');
                return Abs("~/" + rel);
            }
            return "https://via.placeholder.com/600x400?text=No+Image";
        }

        private static string Html(object o)
        {
            return HttpUtility.HtmlEncode(Convert.ToString(o) ?? "");
        }

        private string Abs(string virtualPath)
        {
            return VirtualPathUtility.ToAbsolute(virtualPath);
        }
    }
}
