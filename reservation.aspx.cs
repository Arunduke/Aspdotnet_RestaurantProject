using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace RestorantRestaurant
{
    public partial class reservation : System.Web.UI.Page
    {
        string DBConnection = WebConfigurationManager.ConnectionStrings["SqlConnection"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btn_Reservation_Click(object sender, EventArgs e)
        {
            string Name = txt_book_Name.Text;
            string Email = txt_book_Email.Text;
            string Date = txt_book_Date.Text;
            string Time = txt_book_Time.Text;
            string Phone = txt_book_PNumber.Text;
            string Person = ddl_book_Person.Text;
            string Country = ddl_book_Country.Text;
            string Occation = ddl_book_Occation.Text;

            SqlConnection con = new SqlConnection(DBConnection);
            string qry = "sp_reservation @name, @email, @bookingdate, @bookingtime,  @phone, @noofperson, @country, @occasion";
            SqlCommand cmd = new SqlCommand(qry, con);
            cmd.Parameters.AddWithValue("@name", Name);
            cmd.Parameters.AddWithValue("@email", Email);
            cmd.Parameters.AddWithValue("@bookingdate", Date);
            cmd.Parameters.AddWithValue("@bookingtime", Time);
            cmd.Parameters.AddWithValue("@phone", Phone);
            cmd.Parameters.AddWithValue("@noofperson", Person);
            cmd.Parameters.AddWithValue("@country", Country);
            cmd.Parameters.AddWithValue("@occasion", Occation);
            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            Response.Write("<script>alert('Your Table is Reserverd.');location.replace('viewbooking.aspx');</script>");

            txt_book_Name.Text = "";
            txt_book_Email.Text = "";
            txt_book_Date.Text = "";
            txt_book_Time.Text = "";
            txt_book_PNumber.Text = "";
            ddl_book_Person.SelectedIndex = 0;
            ddl_book_Country.SelectedIndex = 0;
            ddl_book_Occation.SelectedIndex = 0;

        }
    }
}