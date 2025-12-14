using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace cnglocator
{
    public partial class pregister : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                loadallstate();
                loadallcitybystate(Drdstate.Text);
            }


        }

        

        protected void Drdstate_SelectedIndexChanged(object sender, EventArgs e)
        {
            Drdcity.Items.Clear();
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from citytable where statename=@state";
            cmd.Parameters.AddWithValue("@state", Drdstate.Text.Trim());
            SqlDataReader dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                Drdcity.Items.Add(dr["cityname"].ToString());
            }

        }

        protected void Drdcity_SelectedIndexChanged(object sender, EventArgs e)
        {
        }

        public void loadallstate()
        {
            Drdstate.Items.Clear();
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from statetable";
            SqlDataReader dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                Drdstate.Items.Add(dr["statename"].ToString());
            }
        }


        public void loadallcitybystate(String state)
        {
            
        }

        protected void Btnregister_Click(object sender, EventArgs e)
        {
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from pumptbl where mobileno=@mobile";
            cmd.Parameters.AddWithValue("@mobile", Txtmobileno.Text.Trim());
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.HasRows)
            {
                Response.Write("<script>alert('Mobile Number Already Exist, Please contact Admin')</script>");
                Txtmobileno.Text = "";
                Txtmobileno.Focus();
            }
            else
            {
                dr.Dispose();
                cmd.CommandText = "insert into pumptbl values(@pname,@address,@state,@city,@email,@mobile,@pass,@status)";
                cmd.Parameters.AddWithValue("@pname", Txtpumpname.Text.Trim());
                cmd.Parameters.AddWithValue("@address", Txtaddress.Text.Trim());
                cmd.Parameters.AddWithValue("@state", Drdstate.Text.Trim());
                cmd.Parameters.AddWithValue("@city", Drdcity.Text.Trim());
                cmd.Parameters.AddWithValue("@email", Txtemail.Text.Trim());
                cmd.Parameters.AddWithValue("@pass", Txtpassword.Text.Trim());
                cmd.Parameters.AddWithValue("@status", 0);
                cmd.ExecuteNonQuery();
                Response.Redirect("plogin.aspx");
            }
        }

    }
}
        