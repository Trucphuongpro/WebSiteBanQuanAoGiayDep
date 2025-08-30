using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace project1
{
    public class KetNoi
    {
        SqlConnection cnn = new SqlConnection(); 

        public KetNoi()
        {
            cnn.ConnectionString = "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=C:\\Users\\Sang\\Downloads\\project1\\project1\\project1\\App_Data\\MyData.mdf;Integrated Security=True";
        }
        public int ThemXoaSua(string sql)
        {
            SqlCommand cmd = new SqlCommand(sql, cnn);
            cnn.Open();
            int kq = cmd.ExecuteNonQuery();
            cnn.Close();
            return kq;
        }

        public object LayGT(string sql)
        {
            SqlCommand cmd = new SqlCommand(sql, cnn);
            cnn.Open();
            object kq = cmd.ExecuteScalar();
            cnn.Close();
            return kq;
        }

        public DataTable LoadDL(string sql)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter da = new SqlDataAdapter(sql, cnn);
            da.Fill(dt);
            return dt;
        }
    }
}