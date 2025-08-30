using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project1
{
    public partial class WebForm3 : System.Web.UI.Page
    {
        KetNoi ketnoi = new KetNoi();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string makh = Request.QueryString["MAKH"];
                string masp = Request.QueryString["MASP"];
                string sql = "SELECT * FROM SANPHAM WHERE MASP = '" + masp + "'";
                DataTable sanpham = ketnoi.LoadDL(sql);
                string maloai = "";
                if (sanpham.Rows.Count > 0)
                {
                    
                    DataRow row = sanpham.Rows[0];

                    string tenSanPham = row["TENSP"].ToString();
                    string giaSanPham = row["GIA"].ToString();
                    string moTaSanPham = row["MOTA"].ToString();
                    string hinhAnhSanPham = row["HINHANH"].ToString(); 
                    string soluong = row["SOLUONG"].ToString();
                    maloai = row["MALOAI"].ToString();
                    lblProductName.Text = tenSanPham;
                    lblPrice.Text = giaSanPham.ToString() + " VND";
                    lblDescription.Text = moTaSanPham;
                    lblQuantity.Text = soluong;
                    imgProduct.ImageUrl = hinhAnhSanPham;
                }

                string sql2 = "SELECT TOP 5 * FROM SANPHAM WHERE MALOAI = '" + maloai + "'";
                DataListProduct.DataSource = ketnoi.LoadDL(sql2);
                DataListProduct.DataBind();

                if (makh != null)
                {
                    link_more_products.NavigateUrl = "SPTheoLoai.aspx?MAKH=" + makh  + "&&MALOAI=" + maloai; 
                }


            }
        }
        

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            string magh = Request.QueryString["MAKH"];
            string masp = Request.QueryString["MASP"];

            if (magh == null)
            {
                Response.Redirect("Login.aspx");
            }
            else
            {
                string sql1 = "INSERT INTO GIOHANG(MAGH, MASP, SOLUONG) VALUES('" + magh.ToString() + "', '" + masp + "', '"+1+"')";
                string sql2 = "UPDATE GIOHANG SET SOLUONG = SOLUONG + 1 WHERE MASP = '" + masp + "' AND MAGH = '" + magh + "'";
                string sql = "IF EXISTS (SELECT 1 FROM GIOHANG WHERE MASP = '" + masp + "' AND MAGH = '" + magh + "') " + sql2 + "ELSE " + sql1;
                int result = ketnoi.ThemXoaSua(sql);

                if (result > 0)
                {
                    Response.Write("Sản phẩm đã được thêm vào giỏ hàng.");
                }
                else
                {
                    Response.Write("Không thể thêm sản phẩm vào giỏ hàng.");
                }

            }
        }
    }
}