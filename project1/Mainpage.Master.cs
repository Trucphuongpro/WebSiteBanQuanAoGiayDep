using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project1
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        KetNoi ketnoi = new KetNoi();
        protected void Page_Load(object sender, EventArgs e)
        {
            string makh = Request.QueryString["MAKH"];
            if (makh != null)
            {
                hpl_reload.NavigateUrl = "Mainpage.aspx?MAKH=" + makh;
                hpl_trangchu.NavigateUrl = "Mainpage.aspx?MAKH=" + makh;
                hpl_quan.NavigateUrl = "SpTheoLoai.aspx?MAKH=" + makh + "&&MALOAI=LH01";
                hpl_ao.NavigateUrl = "SpTheoLoai.aspx?MAKH=" + makh + "&&MALOAI=LH02";
                hpl_giay.NavigateUrl = "SpTheoLoai.aspx?MAKH=" + makh + "&&MALOAI=LH03";
                hpl_dep.NavigateUrl = "SpTheoLoai.aspx?MAKH=" + makh + "&&MALOAI=LH04";
                hpl_tuisach.NavigateUrl = "SpTheoLoai.aspx?MAKH=" + makh + "&&MALOAI=LH05";
                hpl_thatlung.NavigateUrl = "SpTheoLoai.aspx?MAKH=" + makh + "&&MALOAI=LH06";
                hpl_nam_quan.NavigateUrl = "SpTheoLoai.aspx?MAKH=" + makh + "&&MALOAI=LH01&&GIOITINH=Nam";
                hpl_nam_ao.NavigateUrl = "SpTheoLoai.aspx?MAKH=" + makh + "&&MALOAI=LH02&&GIOITINH=Nam";
                hpl_nam_giay.NavigateUrl = "SpTheoLoai.aspx?MAKH=" + makh + "&&MALOAI=LH03&&GIOITINH=Nam";
                hpl_nam_dep.NavigateUrl = "SpTheoLoai.aspx?MAKH=" + makh + "&&MALOAI=LH04&&GIOITINH=Nam";
                hpl_nam_tuisach.NavigateUrl = "SpTheoLoai.aspx?MAKH=" + makh + "&&MALOAI=LH05&&GIOITINH=Nam";
                hpl_nam_thatlung.NavigateUrl = "SpTheoLoai.aspx?MAKH=" + makh + "&&MALOAI=LH06&&GIOITINH=Nam";
                hpl_nu_quan.NavigateUrl = "SpTheoLoai.aspx?MAKH=" + makh + "&&MALOAI=LH01&&GIOITINH=Nữ";
                hpl_nu_ao.NavigateUrl = "SpTheoLoai.aspx?MAKH=" + makh + "&&MALOAI=LH02&&GIOITINH=Nữ";
                hpl_nu_giay.NavigateUrl = "SpTheoLoai.aspx?MAKH=" + makh + "&&MALOAI=LH03&&GIOITINH=Nữ";
                hpl_nu_dep.NavigateUrl = "SpTheoLoai.aspx?MAKH=" + makh + "&&MALOAI=LH04&&GIOITINH=Nữ";
                hpl_nu_tuisach.NavigateUrl = "SpTheoLoai.aspx?MAKH=" + makh + "&&MALOAI=LH05&&GIOITINH=Nữ";
                hpl_nu_thatlung.NavigateUrl = "SpTheoLoai.aspx?MAKH=" + makh + "&&MALOAI=LH06&&GIOITINH=Nữ";
                txt_login.Text = "Đăng xuất";
            }
            
        }

        protected void btn_find_click(object sender, EventArgs e)
        {
            string makh = Request.QueryString["MAKH"];
            string findname = txt_timkiem.Text;

            if (makh != null) Response.Redirect("FindResults.aspx?MAKH=" + makh + "&&FindName=" + findname);
            else Response.Redirect("FindResults.aspx?Findname=" + findname);
        }

        protected void btn_giohang_click(object sender, EventArgs e)
        {
            string makh = Request.QueryString["MAKH"];
            

            if (makh != null) Response.Redirect("Cart.aspx?MAKH=" + makh);
            else Response.Redirect("Login.aspx");
        }
        
    }
}