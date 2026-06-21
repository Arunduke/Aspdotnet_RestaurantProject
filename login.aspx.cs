using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace RestorantRestaurant
{
    public partial class login : System.Web.UI.Page
    {
        string DbConnection = WebConfigurationManager.ConnectionStrings["SqlConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btn_Login_Click(object sender, EventArgs e)
        {
            string Email = txt_log_Email.Text;
            string Password = txt_log_Password.Text;

            if(txt_log_Email.Text == "admin@123" && txt_log_Password.Text == "123")
            {
               Response.Write("<script>alert('Welcome Admin.');location.replace('billing.aspx');</script>");
            }
            else
            {
                SqlConnection con = new SqlConnection(DbConnection);
                con.Open();
                string qry = "sp_login @usereamil, @userpassword";
                SqlCommand cmd = new SqlCommand(qry, con);
                cmd.Parameters.AddWithValue("@usereamil", Email);
                cmd.Parameters.AddWithValue("@userpassword", Password);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataSet ds = new DataSet();
                da.Fill(ds);

                int a = Convert.ToInt32(ds.Tables[0].Rows.Count);

                if(a > 0)
                {
                    Response.Write("<script>alert('Login Success.');location.replace('/index.aspx');</script>");

                    txt_log_Email.Text = "";
                    txt_log_Password.Text = "";

                }
                else
                {
                    Response.Write("<script>alert('Login Faild.');</script>");
                }
                con.Close();
            }
        }
    }
}