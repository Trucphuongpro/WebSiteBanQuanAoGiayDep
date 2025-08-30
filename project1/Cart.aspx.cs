using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project1
{
    public partial class WebForm7 : System.Web.UI.Page
    {
        KetNoi ketnoi = new KetNoi();
        protected void Page_Load(object sender, EventArgs e)
        {
            string makh = Request.QueryString["MAKH"];
            if (!IsPostBack)
            {
                if (makh!= null)
                {
                    string sql = "SELECT SANPHAM.MASP, SANPHAM.TENSP, SANPHAM.MOTA, SANPHAM.HINHANH, SANPHAM.GIA, GIOHANG.SOLUONG, (GIOHANG.SOLUONG * SANPHAM.GIA) AS THANHTIEN FROM SANPHAM, GIOHANG WHERE SANPHAM.MASP = GIOHANG.MASP AND GIOHANG.MAGH = '"+makh+"'";
                    gv_cart.DataSource = ketnoi.LoadDL(sql);
                    gv_cart.DataBind();
                } else
                {
                    Response.Redirect("Login.aspx");
                }
            }
        }

        protected void gv_cart_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            string makh = Request.QueryString["MAKH"];
            if (e.CommandName == "Cong" || e.CommandName == "Tru")
            {
                string masp = e.CommandArgument.ToString();
                string sql = "SELECT SOLUONG FROM GIOHANG WHERE MASP = '"+masp+"'";
                var slValue = ketnoi.LayGT(sql);
                int sl = slValue != null ? Convert.ToInt32(slValue) : 0;


                if (e.CommandName == "Cong")
                {
                    sl += 1;
                }
                else if (e.CommandName == "Tru" && sl > 1)
                {
                    sl -= 1;
                }
                string sql2 = "UPDATE GIOHANG SET SOLUONG = '" + sl + "' WHERE MASP = '" + masp + "'";
                ketnoi.ThemXoaSua(sql2);
                string sql3 = "SELECT SANPHAM.MASP, SANPHAM.TENSP, SANPHAM.MOTA, SANPHAM.HINHANH, SANPHAM.GIA, GIOHANG.SOLUONG, (GIOHANG.SOLUONG * SANPHAM.GIA) AS THANHTIEN FROM SANPHAM, GIOHANG WHERE SANPHAM.MASP = GIOHANG.MASP AND GIOHANG.MAGH = '" + makh + "'";
                gv_cart.DataSource = ketnoi.LoadDL(sql3);
                gv_cart.DataBind();
            }
        }

        
        

    }
}