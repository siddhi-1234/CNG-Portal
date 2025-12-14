using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
namespace cnglocator
{
    public partial class homepage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            loadpump();
        }


        public void loadpump()
        {
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from pumptbl p, tblavail a, tblmap m where p.pid=a.pid and p.pid=m.pid";
            SqlDataReader dr = cmd.ExecuteReader();
            reppump.DataSource = dr;
            reppump.DataBind();
        }

        protected void btnsearch_Click(object sender, EventArgs e)
        {
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from pumptbl p, tblavail a, tblmap m where p.pid=a.pid and p.pid=m.pid and (p.pname like @search or p.address like @search or p.city like @search or p.state like @search)";
            cmd.Parameters.AddWithValue("@search", "%" + txtsearch.Text.Trim() + "%");
            SqlDataReader dr = cmd.ExecuteReader();
            reppump.DataSource = dr;
            reppump.DataBind();



        }

        protected void reppump_ItemCommand(object source, RepeaterCommandEventArgs e)
        {

        }



    }
}