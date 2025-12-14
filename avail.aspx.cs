using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace cnglocator
{
    public partial class avail : System.Web.UI.Page
    {
        int pid;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (String.IsNullOrEmpty(Session["pumpmobile"] as String))
            {
                Response.Redirect("plogin.aspx");
            }
            else
            {
                loadpumpname(Session["pumpmobile"].ToString());
                dboperations d = new dboperations();
                pid = d.getpidbypumpmobile(Session["pumpmobile"].ToString());
                getcurrentstatus();
            }
        }
        public void loadpumpname(String mobileno)
        {
            dboperations d = new dboperations();
            Label luser = this.Master.FindControl("lblpumpuser") as Label;
            luser.Text = "Welcome: " + d.getpumpnamebymobile(mobileno);
        }






        protected void btnavail_Click(object sender, EventArgs e)
        {
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from tblavail where pid=@pid";
            cmd.Parameters.Add("@pid", pid);
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.HasRows)
            {
                //update query
                dr.Dispose();
                cmd.Dispose();
                SqlCommand cmd1 = new SqlCommand();
                cmd1.Connection = con;
                cmd1.CommandText = "update tblavail set flag=@flag where pid=@pid";
                cmd1.Parameters.Add("@pid", pid);
                cmd1.Parameters.Add("@flag", "Available");
                cmd1.ExecuteNonQuery();
                //Response.Write("<script>alert('Status Updated')</script>");
                getcurrentstatus();
            }
            else
            { 
                //insert query
                dr.Dispose();
                cmd.Dispose();
                SqlCommand cmd1 = new SqlCommand();
                cmd1.Connection = con;
                cmd1.CommandText = "insert into tblavail(pid,flag) values(@pid,@flag)";
                cmd1.Parameters.Add("@flag", "Available");
                cmd1.Parameters.Add("@pid", pid);
                cmd1.ExecuteNonQuery();
                //Response.Write("<script>alert('Status Updated')</script>");
                getcurrentstatus();
            }
        }




        public void getcurrentstatus()
        {
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from tblavail where pid=@pid";
            cmd.Parameters.Add("@pid", pid);
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                String flag = Convert.ToString(dr["flag"]);
                if (flag =="Not Available")
                {
                    lblstatus.Text = "CNG Not Available";
                }
                else if (flag == "Available")
                {
                    lblstatus.Text = "CNG Available";
                }
                else
                { 
                    
                }
            }
        }



        protected void btnnotavil_Click(object sender, EventArgs e)
        {
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from tblavail where pid=@pid";
            cmd.Parameters.Add("@pid", pid);
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.HasRows)
            {
                //update query
                dr.Dispose();
                cmd.Dispose();
                SqlCommand cmd1 = new SqlCommand();
                cmd1.Connection = con;
                cmd1.CommandText = "update tblavail set flag=@flag where pid=@pid";
                cmd1.Parameters.Add("@pid", pid); 
                cmd1.Parameters.Add("@flag", "Not Available");

                cmd1.ExecuteNonQuery();
            //    Response.Write("<script>alert('Status Updated')</script>");
                getcurrentstatus();
            }
            else
            {
                //insert query
                dr.Dispose();
                cmd.Dispose();
                SqlCommand cmd1 = new SqlCommand();
                cmd1.Connection = con;
                cmd1.CommandText = "insert into tblavail(pid,flag) values(@pid,@flag)";
                cmd1.Parameters.Add("@flag", "Not Available");
                cmd1.Parameters.Add("@pid", pid);
                cmd1.ExecuteNonQuery();
              //  Response.Write("<script>alert('Status Updated')</script>");
                getcurrentstatus();
            }
        }
    }
}