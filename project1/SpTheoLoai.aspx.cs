using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project1
{
    public partial class WebForm2 : System.Web.UI.Page
    {
        KetNoi ketnoi = new KetNoi();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                
                
                string maloai = Request.QueryString["MALOAI"].ToString();
                string gioitinh = Request.QueryString["GIOITINH"];
                string sql = "";

                if (gioitinh == null) sql = "SELECT * FROM SANPHAM WHERE MALOAI = '" + maloai + "'";
                else sql = "SELECT * FROM SANPHAM WHERE MALOAI = '" + maloai + "' AND GIOITINH = N'"+ gioitinh.ToString() +"'";
                DataList1.DataSource = ketnoi.LoadDL(sql); 
                DataList1.DataBind();

                string sql2 = "SELECT TENLOAI FROM LOAIHANG WHERE MALOAI = '" + maloai + "'";
                var tenloai = ketnoi.LayGT(sql2);
               
                if (DataList1.Items.Count > 0)
                {
                    Label1.Text = "Danh mục: " + tenloai.ToString(); 
                }

                
            }
        }
        protected void DataList1_ItemDataBound(object sender, DataListItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                // Tìm HyperLink trong DataListItem
                HyperLink hplChiTiet = (HyperLink)e.Item.FindControl("hpl_chitiet");

                // Lấy giá trị MASP từ DataItem
                string masp = DataBinder.Eval(e.Item.DataItem, "MASP").ToString();

                // Kiểm tra nếu có mã khách hàng (MAKH) thì thêm vào URL
                string makh = Request.QueryString["MAKH"];
                if (makh != null)
                {
                    hplChiTiet.NavigateUrl = "ProductDetails.aspx?MAKH=" + makh + "&&MASP=" + masp;
                }
                else
                {
                    // Nếu không có MAKH thì chỉ truyền MASP
                    hplChiTiet.NavigateUrl = "ProductDetails.aspx?MASP=" + masp;
                }
            }
        }
    }
}