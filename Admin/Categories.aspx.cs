using System;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace serena.Admin
{
    public partial class CategoriesPage : Page
    {
        protected override void OnLoad(EventArgs e)
        {
            base.OnLoad(e);

            if (!IsPostBack)
            {
                // Handle delete via querystring (?del=ID) with a simple check
                int delId;
                if (TryGetQueryInt("del", out delId) && delId > 0)
                {
                    DeleteCategory(delId);
                }

                // If editing (?edit=ID), load the record into the form
                int editId;
                if (TryGetQueryInt("edit", out editId) && editId > 0)
                {
                    LoadForEdit(editId);
                }

                BindTable();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            var lbl = Find<Label>("lblMsg");
            var hid = Find<HiddenField>("hidId");
            var txt = Find<TextBox>("txtName");

            string name = (txt != null ? txt.Text.Trim() : "");
            if (string.IsNullOrWhiteSpace(name))
            {
                Show(lbl, "Please enter a category name.", false);
                return;
            }

            int id = 0;
            if (hid != null && !string.IsNullOrEmpty(hid.Value)) int.TryParse(hid.Value, out id);

            try
            {
                // Unique name check (case-insensitive)
                int exists = Db.Scalar<int>(
                    id > 0
                        ? "SELECT COUNT(*) FROM categories WHERE LOWER(name)=LOWER(@n) AND id<>@id"
                        : "SELECT COUNT(*) FROM categories WHERE LOWER(name)=LOWER(@n)",
                    Db.P("@n", name), Db.P("@id", id));
                if (exists > 0)
                {
                    Show(lbl, "Category name already exists.", false);
                    return;
                }

                if (id > 0)
                {
                    Db.Execute("UPDATE categories SET name=@n WHERE id=@id",
                               Db.P("@n", name), Db.P("@id", id));
                    Show(lbl, "Category updated.", true);
                }
                else
                {
                    Db.Execute("INSERT INTO categories (name) VALUES (@n)", Db.P("@n", name));
                    Show(lbl, "Category added.", true);
                }

                // Clear form & refresh list
                if (hid != null) hid.Value = "";
                if (txt != null) txt.Text = "";
                BindTable();
            }
            catch
            {
                Show(lbl, "Save failed.", false);
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/Categories.aspx");
        }

        private void LoadForEdit(int id)
        {
            using (var con = Db.Open())
            using (var cmd = new SqlCommand("SELECT id, name FROM categories WHERE id=@id", con))
            {
                cmd.Parameters.AddWithValue("@id", id);
                using (var r = cmd.ExecuteReader(CommandBehavior.SingleRow))
                {
                    if (r.Read())
                    {
                        var hid = Find<HiddenField>("hidId");
                        var txt = Find<TextBox>("txtName");
                        if (hid != null) hid.Value = Convert.ToString(r["id"]);
                        if (txt != null) txt.Text = Convert.ToString(r["name"]);
                    }
                }
            }
        }

        private void DeleteCategory(int id)
        {
            var lbl = Find<Label>("lblMsg");

            try
            {
                // prevent deletion if products reference this category
                int used = Db.Scalar<int>("SELECT COUNT(*) FROM products WHERE category_id=@id", Db.P("@id", id));
                if (used > 0)
                {
                    Show(lbl, "Cannot delete: category is used by products.", false);
                    return;
                }

                int n = Db.Execute("DELETE FROM categories WHERE id=@id", Db.P("@id", id));
                if (n > 0) Show(lbl, "Category deleted.", true);
                else Show(lbl, "Category not found.", false);
            }
            catch
            {
                Show(lbl, "Delete failed.", false);
            }
        }

        private void BindTable()
        {
            var lit = Find<Literal>("litRows");
            if (lit == null) return;

            var dt = Db.Query(@"
SELECT c.id, c.name, COUNT(p.id) AS product_count
FROM categories c
LEFT JOIN products p ON p.category_id = c.id
GROUP BY c.id, c.name
ORDER BY c.name ASC;");

            var sb = new StringBuilder();
            if (dt.Rows.Count == 0)
            {
                sb.Append("<tr><td colspan='4' class='text-center text-muted py-3'>No categories yet.</td></tr>");
            }
            else
            {
                int i = 0; // zero-based; we display i+1
                foreach (DataRow r in dt.Rows)
                {
                    i++;
                    int id = Convert.ToInt32(r["id"]);
                    string name = Html(r["name"]);
                    int count = Convert.ToInt32(r["product_count"]);

                    sb.Append("<tr>");
                    sb.Append("<td>").Append(i).Append("</td>");
                    sb.Append("<td>").Append(name).Append("</td>");
                    sb.Append("<td class='text-end'>").Append(count).Append("</td>");
                    sb.Append("<td class='text-end'>");
                    sb.Append("<a class='btn btn-sm btn-outline-primary me-2' href='Categories.aspx?edit=").Append(id).Append("'>Edit</a>");
                    sb.Append("<a class='btn btn-sm btn-outline-danger' href='Categories.aspx?del=").Append(id).Append("' ");
                    sb.Append("onclick=\"return confirm('Delete this category?');\">Delete</a>");
                    sb.Append("</td>");
                    sb.Append("</tr>");
                }
            }
            lit.Text = sb.ToString();
        }


        // ------- helpers (designer-free) -------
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

        private static string Html(object o)
        {
            return HttpUtility.HtmlEncode(Convert.ToString(o) ?? "");
        }

        private static bool TryGetQueryInt(string key, out int value)
        {
            value = 0;
            string s = HttpContext.Current.Request.QueryString[key];
            return !string.IsNullOrEmpty(s) && int.TryParse(s, out value);
        }

        private void Show(Label lbl, string msg, bool ok)
        {
            if (lbl == null) return;
            lbl.Text = Server.HtmlEncode(msg);
            lbl.CssClass = ok ? "alert alert-success" : "alert alert-danger";
        }
    }
}
