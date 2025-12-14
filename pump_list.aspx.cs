using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace cnglocator
{
    public partial class pump_list : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            loadpumplist();
        }

        protected void btnshow_Click(object sender, EventArgs e)
        {
            dboperations d=new dboperations();
            SqlConnection con=d.createconnection();
            con.Open();
            SqlCommand cmd=new SqlCommand();
            cmd.Connection=con;
            cmd.CommandText="select * from pumptbl where pname like @search or address like @search or state like @search or city like @search";
            cmd.Parameters.Add("@search","%"+txtadminpump.Text.Trim()+"%");
            SqlDataReader dr=cmd.ExecuteReader();
            gvpumplist.DataSource=dr;
            gvpumplist.DataBind();
        }

        public void loadpumplist()
        {
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from pumptbl";
            SqlDataReader dr = cmd.ExecuteReader();
            gvpumplist.DataSource = dr;
            gvpumplist.DataBind();

            
        }



    }
}