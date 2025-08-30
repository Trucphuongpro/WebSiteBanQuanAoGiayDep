using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project1
{
    public partial class SignUp : System.Web.UI.Page
    {
        KetNoi ketnoi = new KetNoi();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btn_login_click(object sender, EventArgs e)
        {
            Response.Redirect("Login.aspx");
        }

        protected void btn_signup_click(object sender, EventArgs e)
        {
            try
            {
                string username = txt_username.Text;
                string password = txt_password.Text;
                string email = txt_email.Text;
                string sdt = txt_phonenumber.Text;
                string name = txt_name.Text;

                if (!System.Text.RegularExpressions.Regex.IsMatch(email, "^[a-zA-Z0-9._%+-]+@gmail\\.com$"))
                {
                    rfv_email.ErrorMessage = "Nhập sai định dạng email";
                    rfv_email.IsValid = false;  // Đảm bảo validator này không hợp lệ
                    return;
                }
                //else
                //{
                //    rfv_email.ErrorMessage = "";  // Nếu hợp lệ, làm sạch lỗi
                //}

                // Kiểm tra số điện thoại
                if (!System.Text.RegularExpressions.Regex.IsMatch(sdt, "^0\\d{9}$"))
                {
                    rfv_phonenumber.ErrorMessage = "Số điện thoại không hợp lệ";
                    rfv_phonenumber.IsValid = false;  // Đảm bảo validator này không hợp lệ
                    return;
                }
                //else
                //{
                //    rfv_phonenumber.ErrorMessage = "";  // Nếu hợp lệ, làm sạch lỗi
                //}


                // Kiểm tra xem username đã tồn tại chưa
                var check = ketnoi.LayGT("SELECT USERNAME FROM [USER] WHERE USERNAME = '" + username + "'");

                if (check != null && !string.IsNullOrEmpty(check.ToString()))
                {
                    // Username đã tồn tại
                    rfv_username.ErrorMessage = "Tên đăng nhập đã tồn tại";
                    txt_message.Text = "Tên đăng nhập đã tồn tại";
                    return;
                } 
                if (username.Equals("admin"))
                {
                    rfv_username.ErrorMessage = "Tên đăng nhập không được phép đăng ký";
                    return;
                }

                // Lấy mã khách hàng cuối cùng
                string sql = "SELECT TOP 1 MAKH FROM [USER] ORDER BY MAKH DESC";
                object lastMakhObj = ketnoi.LayGT(sql);

                string newCustomerCode;

                if (lastMakhObj != null)
                {
                    // Lấy mã khách hàng cuối cùng và tạo mã mới
                    string lastMakh = lastMakhObj.ToString();
                    string numberPart = lastMakh.Substring(2); // Lấy phần số từ mã KH
                    int newNumber = int.Parse(numberPart) + 1;
                    newCustomerCode = "KH" + newNumber.ToString("D3"); // Tạo mã KH mới
                }
                else
                {
                    // Nếu không có khách hàng nào, khởi tạo mã đầu tiên
                    newCustomerCode = "KH001";
                }

                // Câu lệnh SQL chèn khách hàng mới
                string sqlInsert = $"INSERT INTO [USER] (MAKH, USERNAME, PASSWORD, EMAIL, SDT, TENKH, VAITRO) " +
                                   $"VALUES ('{newCustomerCode}', '{username}', '{password}', '{email}', '{sdt}', N'{name}', 'user')";

                int them = ketnoi.ThemXoaSua(sqlInsert);

                
                // Kiểm tra kết quả và phản hồi
                if (them == 1)
                {
                    txt_message.Text = "Đăng ký thành công";
                    //Response.Write("Đăng ký thành công");
                   
                }
                else
                {
                    txt_message.Text = "Đăng ký không thành công";

                    //Response.Write("Đăng ký không thành công");

                }           
                             
            }
            catch (Exception ex)
            {
                // Ghi lại lỗi nếu có bất kỳ lỗi nào xảy ra
                Response.Write("Lỗi: " + ex.Message);
            }
        }
    }
}