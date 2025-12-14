using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace cnglocator
{
    public partial class admin : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (String.IsNullOrEmpty(Session["adminmobile"] as String))
            {
                Response.Redirect("admin_login.aspx");
            }
            else
            {
                lbladminuser.Text ="Welcome: " + Session["adminmobile"].ToString();
            }
        }

        protected void lbtnlogout_Click(object sender, EventArgs e)
        {
            Session.Abandon();
            Session["adminmobile"] = "";
            Response.Redirect("admin_login.aspx");
        }
    }
}