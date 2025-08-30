using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project1
{
    public partial class WebForm4 : System.Web.UI.Page
    {
        KetNoi ketnoi = new KetNoi();         
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                string findname = Request.QueryString["FindName"].ToString();
                string sql = "SELECT * FROM SANPHAM WHERE LOWER(TENSP) LIKE N'%" + findname + "%'";
                
                DataTable dt = ketnoi.LoadDL(sql);
                if (dt != null && dt.Rows.Count > 0)
                {
                    txt_find_title.Text = "Kết quả tìm kiếm cho: " + findname;
                    DataListFindResult.DataSource = dt;
                    DataListFindResult.DataBind();

                } else
                {
                    txt_find_title.Text = "Không có kết quả tìm kiếm cho: " + findname;
                    string sql2 = "SELECT * FROM SANPHAM";
                    DataListFindResult.DataSource = ketnoi.LoadDL(sql2);
                    DataListFindResult.DataBind();
                }

                
            }
        }
    }
}