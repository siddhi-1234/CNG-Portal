using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

namespace cnglocator
{
    public partial class add_state_city : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            txtstate.Focus();
            if (!IsPostBack)
            {
                loadallstate();
                showallstates();
                showallcities();
            }
        }

        protected void DropDownList2_SelectedIndexChanged(object sender, EventArgs e)
        {

        }



        public void loadallstate()
        {
            drdstate.Items.Clear();
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from statetable";
            SqlDataReader dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                drdstate.Items.Add(dr["statename"].ToString());
            }
        }


        public void showallstates()
        {
            dboperations d = new dboperations();
            DataTable dt = d.loadallstates();
            gvstate.DataSource = dt;
            gvstate.DataBind();
        }





        protected void btnaddstate_Click(object sender, EventArgs e)
        {
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from statetable where statename=@state";
            cmd.Parameters.Add("@state", txtstate.Text.Trim());
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.HasRows)
            {
                Response.Write("<script>alert('State Already Added')</script>");
                txtstate.Text = "";
                txtstate.Focus();
            }
            else
            {
                dr.Dispose();
                cmd.CommandText = "insert into statetable(statename)values(@state)";
                cmd.ExecuteNonQuery();
                txtstate.Text = "";
                txtstate.Focus();
                loadallstate();
                showallstates();
            //    Response.Write("<script>alert('State Added')</script>");
            }
        }

      

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }


       



        protected void gvcity_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int cid = Convert.ToInt32(e.CommandArgument);
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "delete from citytable where cityid=@id";
            cmd.Parameters.AddWithValue("@id", cid);
            cmd.ExecuteNonQuery();
            showallcities();
        }


            

        protected void gvstate_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int sid = Convert.ToInt32(e.CommandArgument);
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "delete from statetable where stateid=@id";
            cmd.Parameters.AddWithValue("@id", sid);
            cmd.ExecuteNonQuery();
            showallstates();
        }

        public void showallcities()
        {
            dboperations d = new dboperations();
            DataTable dt = d.loadallcities();
            gvcity.DataSource = dt;
            gvcity.DataBind();
        }







        protected void btnaddcity_Click(object sender, EventArgs e)
        {
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from citytable where statename=@state and cityname=@city";
            cmd.Parameters.Add("@state", drdstate.Text.Trim());
            cmd.Parameters.Add("@city", txtcity.Text.Trim());
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.HasRows)
            {
                Response.Write("<script>alert('City Already Added')</script>");
                txtstate.Text = "";
                txtstate.Focus();
            }
            else
            {
                dr.Dispose();
                cmd.CommandText = "insert into citytable(statename,cityname)values(@state,@city)";
                cmd.ExecuteNonQuery();
                txtstate.Text = "";
                txtstate.Focus();
                showallcities();


            }



        }
        }
    }
