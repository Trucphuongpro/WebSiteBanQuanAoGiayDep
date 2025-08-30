using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project1
{
    public partial class WebForm5 : System.Web.UI.Page
    {
        KetNoi ketnoi = new KetNoi();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) // Chỉ tải dữ liệu khi trang được tải lần đầu
            {
                LoadMASP();  // Gọi hàm nạp dữ liệu MASP vào DropDownList
            }
        }

        public void LoadMASP()
        {
            // Câu lệnh SQL để lấy danh sách Mã sản phẩm từ bảng SANPHAM
            string sql = "SELECT MALOAI FROM LOAIHANG";

            // Giả sử KetNoi.LoadDL() trả về một DataTable chứa kết quả truy vấn
            DataTable dt = ketnoi.LoadDL(sql);

            // Kiểm tra nếu có dữ liệu
            if (dt != null && dt.Rows.Count > 0)
            {
                // Gán DataTable làm nguồn dữ liệu cho DropDownList
                ddl_masp.DataSource = dt;
                ddl_maloai1.DataSource = dt;
                // Chỉ định cột sẽ hiển thị là MASP (Mã sản phẩm)
                ddl_masp.DataTextField = "MALOAI";
                ddl_maloai1.DataTextField = "MALOAI";
                // Chỉ định cột giá trị cũng là MASP (có thể thay đổi nếu muốn)
                ddl_masp.DataValueField = "MALOAI";
                ddl_maloai1.DataValueField = "MALOAI";
                // Ràng buộc dữ liệu vào DropDownList
                ddl_masp.DataBind();
                ddl_maloai1.DataBind();
                // Thêm tùy chọn đầu tiên "Chọn mã sản phẩm"
                ddl_masp.Items.Insert(0, new ListItem("Chọn mã loại", "0"));
                ddl_maloai1.Items.Insert(0, new ListItem("Chọn mã loại", "0"));
            }
        }

        public void loadDS()
        {
            string sql = "SELECT * FROM SANPHAM";
            gv_sanpham.DataSource = ketnoi.LoadDL(sql);
            gv_sanpham.DataBind();
        }
        protected void btn_load_click(object sender, EventArgs e)
        {
            loadDS();
        }

        
        protected void btn_them_click(object sender, EventArgs e)
        {
            string masp = txt_masp.Text;
            string maloai = ddl_maloai1.SelectedValue.ToString();
            string tensp = txt_tensp.Text;
            string gioitinh = txt_gioitinh.Text;
            string dongia = txt_dongia.Text;
            string soluong = txt_sl.Text;
            string hinhanh = txt_hinhanh.Text;
            string mota = txt_mota.Text;

            var kt = ketnoi.LayGT("SELECT MASP FROM [SANPHAM] WHERE MASP = '" + masp + "'");

            if (kt != null && !string.IsNullOrEmpty(kt.ToString()))
            {
                
                txt_message.Text = "Mã sản phẩm đã tồn tại";
                return;
            }
            

            if (string.IsNullOrEmpty(masp) || string.IsNullOrEmpty(maloai) || string.IsNullOrEmpty(tensp) || string.IsNullOrEmpty(mota) ||
           string.IsNullOrEmpty(gioitinh) || string.IsNullOrEmpty(dongia) || string.IsNullOrEmpty(soluong) || string.IsNullOrEmpty(hinhanh))
            {
                return;
            }
            string sql = "INSERT INTO SANPHAM(MASP, TENSP, HINHANH, MOTA, GIA, SOLUONG, MALOAI, GIOITINH)  VALUES('"+masp+"', N'"+tensp+"', '"+hinhanh+"', N'"+mota+"', "+dongia+", "+soluong+", '"+maloai+"', N'"+gioitinh+"')";
            int check = ketnoi.ThemXoaSua(sql);
            if (check == 1)
            {
                txt_message.Text = "Thêm thành công!";
                ddl_masp.SelectedIndex = 0;
            }
            else
            {
                txt_message.Text = "Thêm thất bại";
            }
            loadDS();
        }

        protected void btn_sua_click(object sender, EventArgs e)
        {
            string masp = txt_masp.Text;
            string maloai = ddl_maloai1.SelectedValue.ToString();
            string tensp = txt_tensp.Text;
            string gioitinh = txt_gioitinh.Text;
            string dongia = txt_dongia.Text;
            string soluong = txt_sl.Text;
            string hinhanh = txt_hinhanh.Text;
            string mota = txt_mota.Text;
            string sql = "UPDATE SANPHAM SET TENSP = N'" + tensp + "',HINHANH = '" + hinhanh + "', MOTA = N'" + mota + "', GIA = " + dongia + ", SOLUONG = " + soluong + ",MALOAI = '" + maloai + "', GIOITINH = N'" + gioitinh + "' MASP = '"+masp+ "' WHERE MASP = '" + masp + "'";
            int check = ketnoi.ThemXoaSua(sql);
            if (check == 1)
            {
                txt_message.Text = "Cập nhật thành công!";
            }
            else
            {
                txt_message.Text = "Cập nhật thất bại";
            }
            loadDS();
        }


        protected void btn_xoa_click(object sender, EventArgs e)
        {
            string masp = txt_masp.Text;
            
            string sql = "DELETE SANPHAM WHERE MASP = '" + masp + "'";
            int check = ketnoi.ThemXoaSua(sql);
            loadDS();
        }

        protected void ddl_masp_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Lấy giá trị MASP đã chọn
            string selectedMALOAI = ddl_masp.SelectedValue;
            if (ddl_masp.SelectedIndex == 0)
            {
                string sql = "SELECT * FROM SANPHAM";
                gv_sanpham.DataSource = ketnoi.LoadDL(sql);
                gv_sanpham.DataBind();
            } else
            {
                string sql = "SELECT * FROM SANPHAM WHERE MALOAI = '" + selectedMALOAI + "'";
                gv_sanpham.DataSource = ketnoi.LoadDL(sql);
                gv_sanpham.DataBind();
            }
            
        }

        protected void btn_find_click(object sender, EventArgs e)
        {
            string findname = txt_findname.Text.ToLower();
            string sql = "SELECT * FROM SANPHAM WHERE LOWER(TENSP) LIKE N'%" + findname + "%'";

            gv_sanpham.DataSource = ketnoi.LoadDL(sql);
            gv_sanpham.DataBind();

        }

        protected void gv_sanpham_SelectedIndexChanged(object sender, EventArgs e)
        {
            txt_masp.Text = ""; // Mã tài khoản (MAKH)
            txt_tensp.Text = ""; // Tên đăng nhập (USERNAME)
            txt_gioitinh.Text = ""; // Mật khẩu (PASSWORD)
            txt_hinhanh.Text = ""; // Gmail (EMAIL)
            
            txt_mota.Text = "";
            txt_sl.Text = "";
            txt_dongia.Text = "";
            if (gv_sanpham.SelectedIndex >= 0)
            {
                // Lấy dòng được chọn
                GridViewRow row = gv_sanpham.SelectedRow;

                // Gán giá trị từ dòng được chọn vào các TextBox tương ứng
                txt_masp.Text = row.Cells[0].Text; 
                txt_tensp.Text = HttpUtility.HtmlDecode(row.Cells[1].Text);
                //txt_hinhanh.Text = row.Cells[2].Text;
                Image img = (Image)row.FindControl("imgHinhAnh"); // Tìm control Image trong hàng được chọn
                if (img != null)
                {
                    txt_hinhanh.Text = img.ImageUrl; // Cập nhật đường dẫn hình ảnh vào TextBox
                }
                txt_mota.Text = HttpUtility.HtmlDecode(row.Cells[3].Text);
                txt_sl.Text = row.Cells[4].Text; 
                txt_dongia.Text = HttpUtility.HtmlDecode(row.Cells[5].Text); 
                string maloai = row.Cells[6].Text;
                ddl_maloai1.SelectedValue = maloai;
                txt_gioitinh.Text = HttpUtility.HtmlDecode(row.Cells[7].Text);

            }
        }
    }
}