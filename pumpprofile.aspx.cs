using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.IO;

namespace cnglocator
{
    public partial class pumpprofile : System.Web.UI.Page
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
            }
        }

        public void loadpumpname(String mobileno)
        {
            dboperations d = new dboperations();
            Label luser = this.Master.FindControl("lblpumpuser") as Label;
            luser.Text = "Welcome: " + d.getpumpnamebymobile(mobileno);
        }

        protected void Btnupload_Click(object sender, EventArgs e)
        {

            String aadhar="", license="";
            dboperations d = new dboperations();
            String adharfile, adharext, licensefile, licenseext;
            adharfile = Fuadhar.FileName;
            adharext = Path.GetExtension(adharfile);
            if (adharext == ".jpg" || adharext == ".jpeg" || adharext == ".png" || adharext == ".bmp")
            {
                aadhar = pid + "aadhar" + adharext;
                Fuadhar.SaveAs(Server.MapPath(aadhar));
            }

            else
            {
                Response.Write("<script>alert('Select only Image File for Adhar')</script>");
            }
            licensefile = Fulicense.FileName;
            licenseext = Path.GetExtension(licensefile);
            if (licenseext == ".jpg" || licenseext == ".jpeg" || licenseext == ".png" || licenseext == ".bmp")
            {
                license = pid + "license" + licenseext;
                Fulicense.SaveAs(Server.MapPath(license));
            }
            else
            {
                Response.Write("<script>alert('Select only Image File for License')</script>");
            }

            if (aadhar.Length<=0 || license.Length<=0)
            {
                Response.Write("<script>alert('Please Upload both Images')</script>");
            }
            else
            {

                SqlConnection con = d.createconnection();
                con.Open();
                SqlCommand cmd = new SqlCommand();
                cmd.Connection = con;
                cmd.CommandText = "insert into tbldocument(pid,adhar,license) values(@pid,@a,@l)";
                cmd.Parameters.AddWithValue("@a", aadhar);
                cmd.Parameters.AddWithValue("@l", license);
                cmd.Parameters.AddWithValue("@pid", pid);
                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('Documents Uploaded..')</script>");
            }

        }
    }
}