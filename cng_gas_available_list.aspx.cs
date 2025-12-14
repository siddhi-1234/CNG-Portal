using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace cnglocator
{
    public partial class cng_gas_available_list : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            loadcnglist();
        }

        protected void btnshow_Click(object sender, EventArgs e)
        {
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from pumptbl pt, tblavail ta where pt.pid=ta.pid and (pname like @search or address like @search or state like @search or city like @search)";
            cmd.Parameters.Add("@search", "%" + txtsearchcng.Text.Trim()+ "%");
            SqlDataReader dr = cmd.ExecuteReader();
            gvcnglist.DataSource = dr;
            gvcnglist.DataBind();
        }
        public void loadcnglist()
        {
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from pumptbl pt, tblavail ta where pt.pid=ta.pid";
            SqlDataReader dr = cmd.ExecuteReader();
            gvcnglist.DataSource = dr;
            gvcnglist.DataBind();


        }


    }
}