using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace cnglocator
{
    public partial class pumphome : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (String.IsNullOrEmpty(Session["pumpmobile"] as String))
            {
                Response.Redirect("plogin.aspx");
            }
            else
            {
                loadpumpname(Session["pumpmobile"].ToString());
               
            }

        }

        public void loadpumpname(String mobileno)
        {
            dboperations d = new dboperations();
            Label luser = this.Master.FindControl("lblpumpuser") as Label;
            luser.Text = "Welcome: " + d.getpumpnamebymobile(mobileno);
        }
    }
}