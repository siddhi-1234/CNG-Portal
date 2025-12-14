using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace cnglocator
{
    public partial class admin_change_password : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnchangepass_Click(object sender, EventArgs e)
        {
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from tbladmin where amob=@mobile and apass=@pass";
            cmd.Parameters.AddWithValue("@mobile", Session["adminmobile"].ToString());
            cmd.Parameters.AddWithValue("@pass", txtoldpass.Text.Trim());
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.HasRows)
            {
                // update query   
                dr.Dispose();
                cmd.CommandText = "update tbladmin set apass=@newpass where amob=@mobile";
                cmd.Parameters.Add("@newpass", txtnewpass.Text.Trim());
                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('Password Changed Successfully!')</script>");
                txtoldpass.Focus();

            }
            else
            {
                Response.Write("<script>alert('Invalid Old Password')</script>");
                txtoldpass.Text = "";
                txtoldpass.Focus();
            }
        }
    }
}