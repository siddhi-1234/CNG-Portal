using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace cnglocator
{
    public partial class pump : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
           
        }

        public void loadpumpname(String mobileno)
        {
            dboperations d = new dboperations();
            lblpumpuser.Text = "Welcome: "+d.getpumpnamebymobile(mobileno);
        }

        protected void lbtnlogout_Click(object sender, EventArgs e)
        {
            Session.Abandon();
            Session["pumpmobile"] = "";
            Response.Redirect("plogin.aspx");
        }

    }
}