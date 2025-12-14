using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace cnglocator
{
    public partial class plogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnlogin_Click(object sender, EventArgs e)
        {
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from pumptbl where mobileno=@mobile and passw=@pass";
            cmd.Parameters.AddWithValue("@mobile", txtmobile.Text.Trim());
            cmd.Parameters.AddWithValue("@pass", txtpassword.Text.Trim());
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.HasRows)
            {
                Session["pumpmobile"] = txtmobile.Text.Trim();
                Response.Redirect("pumphome.aspx");
            }
            else
            {
                Response.Write("<script>alert('Invalid mobile number or password')</script>");
            }
        }

        protected void btnregister_Click(object sender, EventArgs e)
        {
            Response.Redirect("pregister.aspx");
        }
    }
}