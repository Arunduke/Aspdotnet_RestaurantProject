using System;
using System.Collections.Generic;
using System.Data.Common;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Configuration;

namespace RestorantRestaurant
{
    public partial class viewbooking : System.Web.UI.Page
    {
        string DBConnection = WebConfigurationManager.ConnectionStrings["SqlConnection"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                db_Booking();
            }
        }
        private void db_Booking()
        {
            SqlConnection con = new SqlConnection(DBConnection);
            string qry = "sp_fetch_reservation1";
            SqlCommand cmd = new SqlCommand(qry, con);
            DataTable dt = new DataTable();
            con.Open();
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(dt);
            gv_Booking.DataSource = dt;
            gv_Booking.DataBind();
            con.Close();
        }

        protected void gv_Booking_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Cancle")
            {
                int rowIndex = Convert.ToInt32(e.CommandArgument);
                GridViewRow row = gv_Booking.Rows[rowIndex];
                string id = row.Cells[0].Text;

                SqlConnection con = new SqlConnection(DBConnection); ;
                string qry = "sp_delete_reservation @id";
                SqlCommand cmd = new SqlCommand(qry, con);
                cmd.Parameters.AddWithValue("@id", id);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();

                db_Booking();
                Response.Write("<script>alert('Your Table is Cancled.');</script>");
            }
        }
    }
}