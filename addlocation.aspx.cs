using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
namespace cnglocator
{
    public partial class addlocation : System.Web.UI.Page
    {
        int pid;   // global variable


        protected void Page_Load(object sender, EventArgs e)
        {
            if (String.IsNullOrEmpty(Session["pumpmobile"] as String))
            {
                Response.Redirect("plogin.aspx");
            }
            else
            { 
                dboperations d=new dboperations();
                pid = d.getpidbypumpmobile(Session["pumpmobile"].ToString());
            }

        }





        protected void btnadd_Click(object sender, EventArgs e)
        {
            
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "insert into tblmap(pid,link) values(@pid,@link)";
            cmd.Parameters.AddWithValue("@link", txtlink.Text.Trim());
            cmd.Parameters.Add("@pid",pid);
            cmd.ExecuteNonQuery();
            txtlink.Text = "";
        }
    }
}