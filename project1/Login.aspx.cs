using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project1
{
    public partial class Login : System.Web.UI.Page
    {
        KetNoi ketnoi = new KetNoi();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btn_login_onclick(object sender, EventArgs e)
        {
            try
            {
                String username = txt_username.Text;
                String password = txt_password.Text;
                
                String sql = "SELECT * FROM [USER] WHERE username = '" + username + "' AND password = '" + password + "'";
                DataTable user = ketnoi.LoadDL(sql);
                if (user!= null && user.Rows.Count > 0)
                {
                    DataRow row = user.Rows[0];
                    string makh = row["MAKH"].ToString();
                    string vaitro = row["VAITRO"].ToString().Trim();
                    if (vaitro.Equals("Admin"))
                    {
                        Response.Redirect("MainManageProducts.aspx");
                    } else
                    {
                        Response.Redirect("Mainpage.aspx?MAKH=" + makh);
                    }
                } else
                {
                    txt_message.Text = "Mật khẩu hoặc tên đăng nhập không chính xác!";
                }

            } catch (Exception ex)
            {
                Response.Write("Lỗi: " + ex.Message);
            }
        }

        protected void btn_signup_click(object sender, EventArgs e)
        {
            Response.Redirect("SignUp.aspx");
        }
    }
}