using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data.SqlClient;
using System.Data;

namespace cnglocator
{
    public class dboperations
    {
        public SqlConnection createconnection()
        {
            SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\Siddhi S Patil\Desktop\SIDDHI\finalyear\cnglocator\cnglocator\cngdb.mdf;Integrated Security=True;Connect Timeout=30;User Instance=True");
            return con;
        }


        public int getpidbypumpmobile(String pmobile)
        {
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from pumptbl where mobileno=@mobile";
            cmd.Parameters.AddWithValue("@mobile", pmobile);
            SqlDataReader dr = cmd.ExecuteReader();
            dr.Read();
            int pid=Convert.ToInt32(dr["pid"].ToString());
            return pid;
        }


        public String getpumpnamebymobile(String mobile)
        {
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from pumptbl where mobileno=@mobile";
            cmd.Parameters.AddWithValue("@mobile", mobile);
            SqlDataReader dr = cmd.ExecuteReader();
            dr.Read();
            String pumpname = dr["pname"].ToString();
            return pumpname;
        }





        public DataTable loadallstates()
        {
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from statetable order by statename";
            SqlDataAdapter da=new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            return dt;
        }

        public DataTable loadallcities()
        {
            dboperations d = new dboperations();
            SqlConnection con = d.createconnection();
            con.Open();
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "select * from citytable order by cityname";
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            return dt;
        }





    }
}