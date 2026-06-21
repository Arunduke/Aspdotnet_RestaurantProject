using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace RestorantRestaurant
{
    public partial class register : System.Web.UI.Page
    {
        string DbConnection = WebConfigurationManager.ConnectionStrings["SqlConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {

        }
        public bool IsEmailValid(string email)
        {
            string Pattern = "^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+$";

            Regex rx = new Regex(Pattern);
            return rx.IsMatch(email);
        }
        protected void btn_Booking_Click(object sender, EventArgs e)
        {

            string Name = txt_regName.Text;
            string Email = txt_regEmail.Text;
            string Password = txt_regPassword.Text;
            string Mobile = txt_regMobile.Text;

            if (txt_regName.Text != "" && txt_regEmail.Text != "" && txt_regPassword.Text != "" && txt_regMobile.Text != "")
            {
                string emailAddress = txt_regEmail.Text;
                bool IsVaild = IsEmailValid(emailAddress);

                if (IsVaild)
                {
                    SqlConnection con = new SqlConnection(DbConnection);
                    con.Open();
                    string qry = "sp_register @username, @usereamil, @userpassword, @usermobile";
                    SqlCommand cmd = new SqlCommand(qry, con);
                    cmd.Parameters.AddWithValue("@username", Name);
                    cmd.Parameters.AddWithValue("@usereamil", Email);
                    cmd.Parameters.AddWithValue("@userpassword", Password);
                    cmd.Parameters.AddWithValue("@usermobile", Mobile);

                    int a = cmd.ExecuteNonQuery();
                    if(a > 0)
                    {
                        Response.Write("<script>alert('Register Success.');location.replace('/login.aspx');</script>");
                    }
                    else
                    {
                        Response.Write("<script>alert('Register Failed.')</script>");
                        con.Close();
                    }
                }
                else
                {
                    Response.Write("<Script>alert('Enter Is Correct Format.')</script>");
                }
            }
            else
            {
                Response.Write("Fill All Data's");
            }
        }
    }
}