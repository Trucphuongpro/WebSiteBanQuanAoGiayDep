using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project1
{
    public partial class WebForm6 : System.Web.UI.Page
    {
        KetNoi ketnoi = new KetNoi();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) // Chỉ tải dữ liệu khi trang được tải lần đầu
            {
                LoadVAITRO();  // Gọi hàm nạp dữ liệu MASP vào DropDownList
            }
        }

        public void LoadVAITRO()
        {
            // Câu lệnh SQL để lấy danh sách Mã sản phẩm từ bảng SANPHAM
            string sql = "SELECT VT FROM VAITRO";

            // Giả sử KetNoi.LoadDL() trả về một DataTable chứa kết quả truy vấn
            DataTable dt = ketnoi.LoadDL(sql);

            // Kiểm tra nếu có dữ liệu
            if (dt != null && dt.Rows.Count > 0)
            {
                // Gán DataTable làm nguồn dữ liệu cho DropDownList
                ddl_vaitro.DataSource = dt;
                ddl_vaitro1.DataSource = dt;
                // Chỉ định cột sẽ hiển thị là MASP (Mã sản phẩm)
                ddl_vaitro.DataTextField = "VT";
                ddl_vaitro1.DataTextField = "VT";
                // Chỉ định cột giá trị cũng là MASP (có thể thay đổi nếu muốn)
                ddl_vaitro.DataValueField = "VT";
                ddl_vaitro1.DataValueField = "VT";
                // Ràng buộc dữ liệu vào DropDownList
                ddl_vaitro.DataBind();
                ddl_vaitro1.DataBind();

                // Thêm tùy chọn đầu tiên "Chọn mã sản phẩm"
                ddl_vaitro.Items.Insert(0, new ListItem("Chọn vai trò", "0"));
                ddl_vaitro1.Items.Insert(0, new ListItem("Chọn vai trò", "0"));
            }
        }

        public void loadDS()
        {
            string sql = "SELECT * FROM [USER]";
            gv_user.DataSource = ketnoi.LoadDL(sql);
            gv_user.DataBind();
        }
        protected void btn_load_click(object sender, EventArgs e)
        {
            loadDS();
        }


        protected void btn_them_click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return; // Ngăn chặn việc thực thi khi có lỗi từ Validator
            }
            string matk = txt_matk.Text.Trim();
            string username = txt_username.Text.Trim();
            string password = txt_password.Text.Trim();
            string ten = txt_ten.Text.Trim();
            string sdt = txt_sdt.Text.Trim();
            string gmail = txt_gmail.Text.Trim();
            string vaitro = ddl_vaitro1.SelectedValue.Trim();
            if (!System.Text.RegularExpressions.Regex.IsMatch(gmail, "^[a-zA-Z0-9._%+-]+@gmail\\.com$"))
            {
                rfv_gmail.ErrorMessage = "Nhập sai định dạng email";
                rfv_gmail.IsValid = false;  // Đảm bảo validator này không hợp lệ
                return;
            }
            
            if (!System.Text.RegularExpressions.Regex.IsMatch(sdt, "^0\\d{9}$"))
            {
                rfv_sdt.ErrorMessage = "Số điện thoại không hợp lệ";
                rfv_sdt.IsValid = false;  // Đảm bảo validator này không hợp lệ
                return;
            }

            var kt2 = ketnoi.LayGT("SELECT MAKH FROM [USER] WHERE MAKH = '" + matk + "'");

            if (kt2 != null && !string.IsNullOrEmpty(kt2.ToString()))
            {
                txt_message.Text = "Mã tài khoản đã tồn tại";
                return;
            }
            var kt1 = ketnoi.LayGT("SELECT USERNAME FROM [USER] WHERE USERNAME = '" + username + "'");

            if (kt1 != null && !string.IsNullOrEmpty(kt1.ToString()))
            {
                txt_message.Text = "Tên đăng nhập đã tồn tại";
                return;
            }


            if (matk == null || string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password) ||
            string.IsNullOrEmpty(ten) || string.IsNullOrEmpty(sdt) || string.IsNullOrEmpty(gmail) || string.IsNullOrEmpty(vaitro))
            {
                return;
            } else
            {

            string sql = "INSERT INTO [USER](MAKH, USERNAME, PASSWORD, EMAIL, SDT, TENKH, VAITRO)  VALUES('" + matk + "', '" + username + "', '" + password + "', '" + gmail + "', '" + sdt + "', N'" + ten + "', '" + vaitro + "')";
            int check = ketnoi.ThemXoaSua(sql);
                if (check == 1)
                {
                    txt_message.Text = "Thêm thành công!";
                } else
                {
                    txt_message.Text = "Thêm thất bại";
                }
            loadDS();
            }
        }

        protected void btn_sua_click(object sender, EventArgs e)
        {
            string matk = txt_matk.Text;
            string username = txt_username.Text;
            string password = txt_password.Text;
            string ten = txt_ten.Text;
            string sdt = txt_sdt.Text;
            string gmail = txt_gmail.Text;
            string vaitro = ddl_vaitro1.SelectedValue;
            string sql = "UPDATE [USER] SET USERNAME = '" + username + "',PASSWORD = '" + password + "', EMAIL = N'" + gmail + "', SDT = '" + sdt + "', TENKH = '" + ten + "',VAITRO = '" + vaitro + "'  WHERE MAKH = '" + matk + "'";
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
            string matk = txt_matk.Text;

            string sql = "DELETE [USER] WHERE MAKH = '" + matk + "'";
            int check = ketnoi.ThemXoaSua(sql);
            if (check == 1)
            {
                txt_message.Text = "Xóa thành công!";
            }
            else
            {
                txt_message.Text = "Xóa thất bại";
            }
            loadDS();
        }

        protected void ddl_masp_SelectedIndexChanged(object sender, EventArgs e)
        {
            
            string selectedVaiTro = ddl_vaitro.SelectedValue;

            string sql = "SELECT * FROM [USER] WHERE VAITRO = '" + selectedVaiTro + "'";
            gv_user.DataSource = ketnoi.LoadDL(sql);
            gv_user.DataBind();

        }

        protected void btn_find_click(object sender, EventArgs e)
        {
            string findname = txt_findname.Text.ToLower();
            string sql = "SELECT * FROM [USER] WHERE LOWER(TENKH) LIKE N'%" + findname + "%'";

            gv_user.DataSource = ketnoi.LoadDL(sql);
            gv_user.DataBind();

        }

        protected void gv_user_SelectedIndexChanged(object sender, EventArgs e)
        {
            txt_matk.Text = ""; // Mã tài khoản (MAKH)
            txt_username.Text = ""; // Tên đăng nhập (USERNAME)
            txt_password.Text = ""; // Mật khẩu (PASSWORD)
            txt_gmail.Text = ""; // Gmail (EMAIL)
            txt_sdt.Text = ""; // Số điện thoại (SDT)
            txt_ten.Text = "";
            if (gv_user.SelectedIndex >= 0)
            {
                // Lấy dòng được chọn
                GridViewRow row = gv_user.SelectedRow;

                // Gán giá trị từ dòng được chọn vào các TextBox tương ứng
                txt_matk.Text = row.Cells[0].Text; // Mã tài khoản (MAKH)
                txt_username.Text = row.Cells[1].Text; // Tên đăng nhập (USERNAME)
                txt_password.Text = row.Cells[2].Text; // Mật khẩu (PASSWORD)
                txt_gmail.Text = row.Cells[3].Text; // Gmail (EMAIL)
                txt_sdt.Text = row.Cells[4].Text; // Số điện thoại (SDT)
                txt_ten.Text = HttpUtility.HtmlDecode(row.Cells[5].Text); // Tên khách hàng (TENKH)
                string vaitro = row.Cells[6].Text;
                ddl_vaitro1.SelectedValue = vaitro;

            }
        }
    }
}