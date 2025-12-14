using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace cnglocator
{
    public partial class pump_change_password : System.Web.UI.Page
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

        protected void btnpumpchangepass_Click(object sender, EventArgs e)
        {
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from pumptbl where mobileno=@mobile and passw=@pass";
            cmd.Parameters.AddWithValue("@mobile", Session["pumpmobile"].ToString());
            cmd.Parameters.AddWithValue("@pass", txtpumpoldpass.Text.Trim());
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.HasRows)
            {
             // update query   
                dr.Dispose();
                cmd.CommandText = "update pumptbl set passw=@newpass where mobileno=@mobile";
                cmd.Parameters.Add("@newpass",txtpumpnewpass.Text.Trim());
                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('Password Changed Successfully!')</script>");
                txtpumpoldpass.Focus();

            }
            else
            {
                Response.Write("<script>alert('Invalid Old Password')</script>");
                txtpumpoldpass.Text = "";
                txtpumpoldpass.Focus();
            }
     
  
        }
    }
}