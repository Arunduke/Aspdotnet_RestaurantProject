using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace RestorantRestaurant
{
    public partial class billing : System.Web.UI.Page
    {
        string DBConnection = WebConfigurationManager.ConnectionStrings["SqlConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGrid();
            }
        }

        protected void btn_Add1_Click(object sender, EventArgs e)
        {
            txt_itm_Name.Text = "BlueBerry Mojito";
            txt_itm_Price.Text = "100";
        }

        protected void btn_Add2_Click(object sender, EventArgs e)
        {
            txt_itm_Name.Text = "Lime Soda";
            txt_itm_Price.Text = "80";
        }

        protected void btn_Add3_Click(object sender, EventArgs e)
        {
            txt_itm_Name.Text = "Lime Mint";
            txt_itm_Price.Text = "50";
        }

        protected void btn_Add4_Click(object sender, EventArgs e)
        {
            txt_itm_Name.Text = "Ice Cream";
            txt_itm_Price.Text = "90";
        }

        protected void btn_Add5_Click(object sender, EventArgs e)
        {
            txt_itm_Name.Text = "Vennila Shake";
            txt_itm_Price.Text = "120";
        }

        protected void btn_Add6_Click(object sender, EventArgs e)
        {
            txt_itm_Name.Text = "Oreo Shake";
            txt_itm_Price.Text = "130";
        }

        protected void btn_Add7_Click(object sender, EventArgs e)
        {
            txt_itm_Name.Text = "Chicken Biryani";
            txt_itm_Price.Text = "250";
        }

        protected void btn_Add8_Click(object sender, EventArgs e)
        {
            txt_itm_Name.Text = "Mutton Biryani";
            txt_itm_Price.Text = "350";
        }

        protected void btn_Add9_Click(object sender, EventArgs e)
        {
            txt_itm_Name.Text = "Egg Biryani";
            txt_itm_Price.Text = "150";
        }

        protected void btn_Add10_Click(object sender, EventArgs e)
        {
            txt_itm_Name.Text = "Fish Biryani";
            txt_itm_Price.Text = "150";
        }

        protected void btn_Add11_Click(object sender, EventArgs e)
        {
            txt_itm_Name.Text = "MUTTON PEPPER TAWA FRY";
            txt_itm_Price.Text = "250";
        }

        protected void btn_Add12_Click(object sender, EventArgs e)
        {
            txt_itm_Name.Text = "CHICKEN MANCHURIAN";
            txt_itm_Price.Text = "200";
        }

        protected void btn_Add13_Click(object sender, EventArgs e)
        {
            txt_itm_Name.Text = "AH SPECIAL TAWA PLATTER";
            txt_itm_Price.Text = "1100";
        }

        protected void btn_Add14_Click(object sender, EventArgs e)
        {
            txt_itm_Name.Text = "Rosted Fish";
            txt_itm_Price.Text = "360";
        }

        protected void btn_Add15_Click(object sender, EventArgs e)
        {
            txt_itm_Name.Text = "Chicken Fizza";
            txt_itm_Price.Text = "280";
        }

        protected void btn_Add16_Click(object sender, EventArgs e)
        {
            txt_itm_Name.Text = "Grill Chicken";
            txt_itm_Price.Text = "450";
        }

        protected void btn_Add17_Click(object sender, EventArgs e)
        {
            txt_itm_Name.Text = "Shawarma";
            txt_itm_Price.Text = "110";
        }

        protected void btn_Add18_Click(object sender, EventArgs e)
        {
            txt_itm_Name.Text = "Chicken Burger";
            txt_itm_Price.Text = "150";
        }

        protected void CalCulate(object sender, EventArgs e)
        {
            decimal qty = 0, price = 0, discount = 0, gst = 0;

            decimal.TryParse(ddl_itm_Qty.Text, out qty);
            decimal.TryParse(txt_itm_Price.Text, out price);
            decimal.TryParse(ddl_Discount.Text, out discount);
            decimal.TryParse(ddl_Gst.Text, out gst);

            // Step 1: Total = Qty * Price
            decimal total = qty * price;
            txt_Total.Text = total.ToString("0.00");

            // Step 2: DiscountAmount = Total * (Discount / 100)
            decimal discountAmount = total * (discount / 100);

            // Step 3: PriceAfterDiscount = Total - DiscountAmount
            decimal afterDiscount = total - discountAmount;

            // Step 4: GSTAmount = AfterDiscount * (GST / 100)
            decimal gstAmount = afterDiscount * (gst / 100);

            // Step 5: FinalTotal = AfterDiscount + GSTAmount
            decimal finalTotal = afterDiscount + gstAmount;

            txt_grnd_Total.Text = finalTotal.ToString("0.00");
        }

        private void BindGrid()
        {
            if (ViewState["dt"] == null)
            {
                DataTable dt = new DataTable();
                dt.Columns.Add("item");
                dt.Columns.Add("price");    
                dt.Columns.Add("qty");
                dt.Columns.Add("dis");
                dt.Columns.Add("gst");
                dt.Columns.Add("total");

                ViewState["dt"] = dt;
            }
            gv_Menu.DataSource = (DataTable)ViewState["dt"];
            gv_Menu.DataBind();
        }
        protected void btn_Billing_Click(object sender, EventArgs e)
        {
            DataTable dt = ViewState["dt"] as DataTable;

            DataRow dr = dt.NewRow();
            dr["item"] = txt_itm_Name.Text;
            dr["price"] = txt_itm_Price.Text;
            dr["qty"] = ddl_itm_Qty.Text;
            dr["dis"] = ddl_Discount.Text;
            dr["gst"] = ddl_Gst.Text;
            dr["total"] = txt_grnd_Total.Text;

            dt.Rows.Add(dr);

            ViewState["dt"] = dt;

            gv_Menu.DataSource = dt;
            gv_Menu.DataBind();

            CalculateGrandTotal();

            txt_itm_Name.Text = "";
            txt_itm_Price.Text = "";
            ddl_itm_Qty.Text = "";
            ddl_Discount.Text = "";
            ddl_Gst.Text = "";
            //  txt_grnd_Total.Text = "";
            txt_Total.Text = "";
        }

        protected void gv_Menu_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Remove")
            {
                int rowIndex = Convert.ToInt32(e.CommandArgument);
                DataTable dt = ViewState["dt"] as DataTable;

                dt.Rows[rowIndex].Delete();
                dt.AcceptChanges();

                ViewState["dt"] = dt;

                gv_Menu.DataSource = dt;
                gv_Menu.DataBind();

                CalculateGrandTotal();
            }
        }

        private void CalculateGrandTotal()
        {
            DataTable dt = ViewState["dt"] as DataTable;

            decimal grandTotal = 0;

            foreach (DataRow row in dt.Rows)
            {
                if (row["Total"] != DBNull.Value && row["Total"].ToString() != "")
                    grandTotal += Convert.ToDecimal(row["Total"]);

            }
            txt_grnd_Total.Text = grandTotal.ToString("0.00");
        }
        protected void btn_finalSumbit_Click(object sender, EventArgs e)
        {
            //try
            //{
            SqlConnection con = new SqlConnection(DBConnection);
            con.Open();
            //  string qry = "sp_bill_master @customername, @paymenttype, @grandtotal";
            SqlCommand cmd = new SqlCommand("INSERT INTO tbl_bill_master(customername, paymenttype, grandtotal) OUTPUT INSERTED.billid VALUES(@customername, @paymenttype, @grandtotal)", con);

            cmd.Parameters.AddWithValue("@customername", txt_cus_Name.Text);
            cmd.Parameters.AddWithValue("@paymenttype", ddl_Payment.SelectedItem.Text);
            cmd.Parameters.AddWithValue("@grandtotal", txt_grnd_Total.Text);


            int BillID = Convert.ToInt32(cmd.ExecuteScalar());


            foreach (GridViewRow row in gv_Menu.Rows)
            {
                string itemName = row.Cells[0].Text;
                decimal price = Convert.ToDecimal(row.Cells[1].Text);
                int qty = Convert.ToInt32(row.Cells[2].Text);
                decimal discount = Convert.ToDecimal(row.Cells[3].Text);
                decimal gst = Convert.ToDecimal(row.Cells[4].Text);
                decimal total = Convert.ToDecimal(row.Cells[5].Text);

                // string qry2 = "sp_bill_detailsnew";
                SqlCommand cmd2 = new SqlCommand("sp_bill_detailsnew", con);
                cmd2.CommandType = CommandType.StoredProcedure;
                cmd2.Parameters.AddWithValue("@billid", BillID);
                cmd2.Parameters.AddWithValue("@itemname", itemName);
                cmd2.Parameters.AddWithValue("@price", price);
                cmd2.Parameters.AddWithValue("@quantity", qty);
                cmd2.Parameters.AddWithValue("@discount", discount);
                cmd2.Parameters.AddWithValue("@gst", gst);
                cmd2.Parameters.AddWithValue("@total", total);

                cmd2.ExecuteNonQuery();

            }

            con.Close();

            // 3️⃣ Redirect to Invoice Page
            Response.Write("<script>alert('Bill Saved Successfully!');</script>");
            Response.Redirect("Print.aspx?@billid=" + BillID);


            txt_cus_Name.Text = "";
            txt_grnd_Total.Text = "";
            ddl_Payment.Text = "";
            //}
            //catch(Exception ex)
            //{
            //    Response.Write(ex.Message);
            //}
            //INSERT INTO tbl_bill_details1(billid, itemname, price, quantity, discount, gst, total) VALUES(@billid, @itemname, @price, @quantity, @discount, @gst, @total)



        }
    }
}