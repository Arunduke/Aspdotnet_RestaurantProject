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
    public partial class menu : System.Web.UI.Page
    {
        string DBConnection = WebConfigurationManager.ConnectionStrings["SqlConnection"].ConnectionString;

        DataTable dt;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                dt = new DataTable();
                dt.Columns.Add("item", typeof(string));
                dt.Columns.Add("price", typeof(decimal));
                dt.Columns.Add("qty", typeof(int));
                dt.Columns.Add("amount", typeof(decimal));

                ViewState["Bill"] = dt;
                //ViewState["dt"] = dt;
            }
        }

        //private void BindGrid()
        //{
        //    if (ViewState["dt"] == null)
        //    {
        //        DataTable dt = new DataTable();
        //        dt.Columns.Add("itemName");
        //        dt.Columns.Add("itemPrice");
        //        dt.Columns.Add("quantity");

        //        ViewState["dt"] = dt;
        //    }
        //    gv_online_Order.DataSource = (DataTable)ViewState["dt"];
        //    gv_online_Order.DataBind();
        //}

        protected void btn_add_List_Click(object sender, EventArgs e)
        {
            string Item = txt_odr_Iname.Text;
            decimal Price = Convert.ToDecimal(txt_odr_Iprice.Text);
            int Qty = Convert.ToInt32(txt_odr_Iqty.Text);
            decimal Amount = Price * Qty;

            dt = (DataTable)ViewState["Bill"];

            DataRow dr = dt.NewRow();
            dr["item"] = Item;
            dr["price"] = Price;
            dr["qty"] = Qty;
            dr["amount"] = Amount;
            dt.Rows.Add(dr);

            ViewState["Bill"] = dt;

            gv_online_Order.DataSource = dt;
            gv_online_Order.DataBind();

            Calculate();

            txt_odr_Iname.Text = "";
            txt_odr_Iprice.Text = "";
            txt_odr_Iqty.Text = "";
            txt_odr_Iprice.Focus();

        }
        private void Calculate()
        {
            decimal total = 0;

            dt = (DataTable)ViewState["Bill"];

            foreach(DataRow row in dt.Rows)
            {
                total += Convert.ToDecimal(row["Amount"]);
            }
            txt_odr_CusTotal.Text = total.ToString("0.00");

        }

        protected void btn_plc_Order_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(DBConnection);
            con.Open();
            string qry = "sp_customer @customerName, @phone, @address, @total, @payment";
            SqlCommand cmd = new SqlCommand(qry, con);
            cmd.Parameters.AddWithValue("@customerName", txt_odr_CusName.Text);
            cmd.Parameters.AddWithValue("@phone", txt_odr_CusPhone.Text);
            cmd.Parameters.AddWithValue("@address", txt_odr_CusAddress.Text);
            cmd.Parameters.AddWithValue("@total", txt_odr_CusTotal.Text);
            cmd.Parameters.AddWithValue("@payment", ddl_odr_Type.Text);

            int CustomerID = Convert.ToInt32(cmd.ExecuteScalar());

            foreach(GridViewRow row in gv_online_Order.Rows)
            {
                string itemName = row.Cells[0].Text;
                decimal Price = Convert.ToDecimal(row.Cells[1].Text);
                int Qty = Convert.ToInt32(row.Cells[2].Text);
                decimal Amount = Convert.ToDecimal(row.Cells[3].Text);

                SqlCommand cmd2 = new SqlCommand("sp_items", con);
                cmd2.CommandType = CommandType.StoredProcedure;
                cmd2.Parameters.AddWithValue("@customerId", CustomerID);
                cmd2.Parameters.AddWithValue("@itemName", itemName);
                cmd2.Parameters.AddWithValue("@price", Price);
                cmd2.Parameters.AddWithValue("@quantity", Qty);
                cmd2.Parameters.AddWithValue("@amount", Amount);

                cmd2.ExecuteNonQuery();
            }
            con.Close();
            Response.Write("<script>alert('Your Order is Send to Kitchen!');location.replace('vieworder.aspx');</script>");

            txt_odr_CusName.Text = "";
            txt_odr_CusPhone.Text = "";
            txt_odr_CusAddress.Text = "";
            txt_odr_CusTotal.Text = "";
        }

        protected void gv_online_Order_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if(e.CommandName == "remove")
            {
                DataTable dt = ViewState["Bill"] as DataTable;

                if (dt == null)
                    return;

                int rowIndex = Convert.ToInt32(e.CommandArgument);

                if(rowIndex >= 0 && rowIndex < dt.Rows.Count)
                {
                    dt.Rows.RemoveAt(rowIndex);

                }

                ViewState["Bill"] = dt;

                gv_online_Order.DataSource = dt;
                gv_online_Order.DataBind();

                Calculate();
            }
        }
    }
}