using System;
using System.Collections;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

namespace serena
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) ApplyActiveNav();
            ShowMemberOrGuest();
            // Do NOT rely only on Load for the count; PreRender will run every time.
        }

        protected void Page_PreRender(object sender, EventArgs e)
        {
            // Always recompute right before rendering
            SetCartCount();
            ApplyNoCache();
        }

        private void ApplyActiveNav()
        {
            string path = VirtualPathUtility.ToAppRelative(Request.AppRelativeCurrentExecutionFilePath).ToLowerInvariant();
            SetActive("navHome", path.EndsWith("/default.aspx"));
            SetActive("navShop", path.EndsWith("/catalog.aspx"));
            SetActive("navAbout", path.EndsWith("/about.aspx"));
            SetActive("navContact", path.EndsWith("/contact.aspx"));
            SetActive("navFeedback", path.EndsWith("/feedback.aspx"));
        }

        private void SetActive(string anchorId, bool active)
        {
            var a = FindControl(anchorId) as HtmlAnchor;
            if (a == null) return;

            string cls = a.Attributes["class"] ?? "";
            bool has = cls.IndexOf("active", StringComparison.OrdinalIgnoreCase) >= 0;

            if (active && !has)
            {
                a.Attributes["class"] = (cls + " active").Trim();
                a.Attributes["aria-current"] = "page";
            }
            else if (!active && has)
            {
                a.Attributes["class"] = (" " + cls + " ").Replace(" active ", " ").Trim();
                a.Attributes.Remove("aria-current");
            }
        }

        private void ShowMemberOrGuest()
        {
            var guest = FindControl("phGuest") as HtmlGenericControl;
            var member = FindControl("phMember") as HtmlGenericControl;
            bool isMember = (Session["MEMBER_ID"] != null);

            if (guest != null) guest.Attributes["class"] = isMember ? "d-none" : "d-flex gap-4";
            if (member != null) member.Attributes["class"] = isMember ? "d-block" : "d-none";
        }

        // --- Updated: compute from CART_DICT/Hashtable only; never trust stale CartQty ---
        private void SetCartCount()
        {
            int qty = 0;

            var dict = Session["CART_DICT"] as Dictionary<int, int>;
            if (dict != null)
            {
                foreach (var kv in dict) qty += kv.Value;
            }
            else
            {
                var ht = Session["CART_DICT"] as Hashtable;
                if (ht != null)
                {
                    foreach (DictionaryEntry de in ht)
                        qty += Convert.ToInt32(de.Value);
                }
                // If no cart in session, qty stays 0 (don’t fall back to old CartQty)
            }

            // Keep a single source of truth
            Session["CartQty"] = qty;

            var badge = FindControl("cartBadge") as HtmlGenericControl;
            var lit = FindControl("litCartCount") as Literal;

            if (badge != null) badge.Visible = qty > 0;
            if (lit != null) lit.Text = qty.ToString();
        }

        // Prevent the browser from reusing a cached navbar after redirects
        private void ApplyNoCache()
        {
            Response.Cache.SetCacheability(System.Web.HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.Cache.SetExpires(DateTime.UtcNow.AddMinutes(-1));
            Response.Cache.AppendCacheExtension("must-revalidate, proxy-revalidate");
            Response.Headers["Pragma"] = "no-cache";
        }
    }
}
