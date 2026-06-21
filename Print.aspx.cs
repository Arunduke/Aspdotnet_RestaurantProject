using CrystalDecisions.CrystalReports.Engine;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace RestorantRestaurant
{
    public partial class Print : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ReportDocument rpt = new ReportDocument();

                int billId = Convert.ToInt32(Request.QueryString["@billid"]);

                string repotrPath = Server.MapPath("~/BillReport.rpt");
                rpt.Load(repotrPath);

                rpt.SetDatabaseLogon("admin", "password123", "ARUN\\SQLEXPRESS", "db_asp_restaurant");
                rpt.SetParameterValue("@billid", billId);

                CrystalReport_Viewer.ReportSource = rpt;
                CrystalReport_Viewer.DataBind();

                Session["ReportDocument"] = rpt;
            }
            else
            {
                ReportDocument rpt = Session["ReportDocument"] as ReportDocument;
                CrystalReport_Viewer.ReportSource = rpt;
            }
        }
    }
}