using System;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;

namespace serena.Site
{
    public partial class ProductPage : Page
    {
        private int ProductId
        {
            get { return ViewState["ProductId"] == null ? 0 : (int)ViewState["ProductId"]; }
            set { ViewState["ProductId"] = value; }
        }

        private int CurrentStock
        {
            get { return ViewState["CurrentStock"] == null ? 0 : (int)ViewState["CurrentStock"]; }
            set { ViewState["CurrentStock"] = value; }
        }

        private int? CurrentCategoryId
        {
            get { return ViewState["CurrentCategoryId"] as int?; }
            set { ViewState["CurrentCategoryId"] = value; }
        }

        protected override void OnLoad(EventArgs e)
        {
            base.OnLoad(e);
            if (!IsPostBack)
            {
                // Prefer route slug
                string slug = Convert.ToString(Page.RouteData.Values["slug"]);
                if (!string.IsNullOrEmpty(slug))
                {
                    LoadProductBySlug(slug);
                    return;
                }

                // (optional) fallback: id querystring
                int id;
                if (int.TryParse(Request.QueryString["id"], out id))
                {
                    LoadProduct(id);
                    return;
                }

                ShowNotFound();
            }
        }

        private void LoadProductBySlug(string slug)
        {
            // from "/product/{slug}"
            string s = (slug ?? "").ToLowerInvariant();
            string nameGuess = HttpUtility.UrlDecode(s).Replace("-", " ");

            // Match either by normalized slug or exact name (case-insensitive)
            var dt = Db.Query(@"
SELECT TOP 1
  p.id, p.name, p.description, p.image, p.price, p.stock, p.category_id,
  c.name AS category_name
FROM products p
LEFT JOIN categories c ON c.id = p.category_id
WHERE p.is_show = 1 AND
(
    LOWER(p.name) = @name
    OR REPLACE(REPLACE(REPLACE(LOWER(p.name), ' ', '-'), '&', 'and'), '''', '') = @slug
);",
                new SqlParameter("@name", nameGuess),
                new SqlParameter("@slug", s));

            if (dt.Rows.Count == 0)
            {
                ShowNotFound();
                return;
            }

            // Reuse your existing binding logic
            var r = dt.Rows[0];
            int id = Convert.ToInt32(r["id"]);
            // If you already have a method that binds by DataRow, use it.
            // Otherwise, move the binding logic from LoadProduct(int) here.
            // For brevity, call existing loader by id:
            LoadProduct(id);
        }

        private void LoadProduct(int id)
        {
            var sql = @"
SELECT TOP 1
  p.id, p.name, p.description, p.image, p.price, p.stock, p.category_id,
  c.name AS category_name
FROM products p
LEFT JOIN categories c ON c.id = p.category_id
WHERE p.id = @id AND p.is_show = 1;";

            var dt = Db.Query(sql, new SqlParameter("@id", id));

            if (dt.Rows.Count == 0)
            {
                ShowNotFound();
                return;
            }

            var r = dt.Rows[0];

            // Core fields
            string name = Html(r["name"]);
            string category = Html(r["category_name"]);
            decimal price = Convert.ToDecimal(r["price"]);
            int stock = Convert.ToInt32(r["stock"]);
            int? catId = r["category_id"] == DBNull.Value ? (int?)null : Convert.ToInt32(r["category_id"]);
            string desc = Html(r["description"]);
            string imgUrl = GetProductImageUrl(Convert.ToString(r["image"]));

            // Bind to UI
            litName.Text = name;
            litCategory.Text = string.IsNullOrEmpty(category) ? "-" : category;
            litPrice.Text = price.ToString("N2");
            litDesc.Text = desc.Replace("\n", "<br/>");

            imgProduct.Src = imgUrl;
            imgProduct.Alt = name;

            // Stock
            CurrentStock = stock;
            var badge = (System.Web.UI.HtmlControls.HtmlGenericControl)FindControl("badgeStock");
            if (badge != null)
            {
                badge.InnerText = stock > 0 ? "In stock: " + stock : "Out of stock";
                badge.Attributes["class"] = stock > 0 ? "badge text-bg-success" : "badge text-bg-secondary";
            }

            // Category link back
            lnkBack.NavigateUrl = ResolveUrl("~/Catalog.aspx?page=1");

            // Enable add to cart only if in stock
            btnAdd.Enabled = stock > 0;

            pnlProduct.Visible = true;
            pnlNotFound.Visible = false;
        }

        private void ShowNotFound()
        {
            pnlProduct.Visible = false;
            pnlNotFound.Visible = true;
        }

        // ---------- Cart ----------
        protected void btnMinus_Click(object sender, EventArgs e)
        {
            int q = GetQty();
            if (q > 1) q--;
            txtQty.Text = q.ToString();
        }

        protected void btnPlus_Click(object sender, EventArgs e)
        {
            int q = GetQty();
            if (CurrentStock > 0 && q < CurrentStock) q++;
            else q++;
            txtQty.Text = q.ToString();
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (ProductId <= 0) return;

            int qty = GetQty();
            if (qty < 1) qty = 1;
            if (CurrentStock > 0 && qty > CurrentStock) qty = CurrentStock;

            var cart = GetCart();
            if (cart.ContainsKey(ProductId)) cart[ProductId] += qty;
            else cart[ProductId] = qty;
            SaveCart(cart);

            // stay on page; you can show a toast/alert if you wish
        }

        private int GetQty()
        {
            int q;
            if (!int.TryParse(txtQty.Text, out q)) q = 1;
            return q;
        }

        private System.Collections.Generic.Dictionary<int, int> GetCart()
        {
            const string key = "CART_DICT";
            if (Session[key] == null)
                Session[key] = new System.Collections.Generic.Dictionary<int, int>();
            return (System.Collections.Generic.Dictionary<int, int>)Session[key];
        }

        private void SaveCart(System.Collections.Generic.Dictionary<int, int> cart)
        {
            Session["CART_DICT"] = cart;
        }

        // ---------- Helpers ----------
        private string GetProductImageUrl(string dbValue)
        {
            if (!string.IsNullOrWhiteSpace(dbValue))
            {
                string rel = dbValue.TrimStart('~', '/');
                return ResolveUrl("~/" + rel);
            }
            return "https://via.placeholder.com/800x600?text=No+Image";
        }

        private static string Html(object o)
        {
            return HttpUtility.HtmlEncode(Convert.ToString(o) ?? "");
        }
    }
}
