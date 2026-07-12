using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
namespace Online_Auction_System
{
    public partial class Dashboard : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\NISHA SONI\source\OneDrive\Documents\Visual Studio 2010\Projects\online auction system\Online Auction System\App_Data\auctionsystem.mdf;Integrated Security=True;User Instance=True");
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashBoardData();
            }


        }
        private void LoadDashBoardData()
        {
            try
            {
                con.Open();
                int n = 0;
                string totalusers = "SELECT count(*) from register";
                SqlCommand cmdtotalusers = new SqlCommand(totalusers, con);
              
                lblTotalUsers.Text = cmdtotalusers.ExecuteScalar().ToString();

                string totalproduct = "SELECT count(*) from Product";
                SqlCommand cmdtotalproduct = new SqlCommand(totalproduct, con);
                cmdtotalproduct.Parameters.AddWithValue("@n", n);
                lblTotalproduct.Text = cmdtotalproduct.ExecuteScalar().ToString();

                string bidproduct = "SELECT count(*) from Bid";
                SqlCommand cmdbidproduct = new SqlCommand(bidproduct, con);
                cmdtotalproduct.Parameters.AddWithValue("@n", n);
                lblTotalBids.Text = cmdbidproduct.ExecuteScalar().ToString();

                string bidcount = "SELECT count(*) from Product where AuctionEndTime > GETDATE()";
                SqlCommand cmdbidcount = new SqlCommand(bidcount, con);
                cmdbidproduct.Parameters.AddWithValue("@n", 0);
                lblActiveproduct.Text = cmdbidproduct.ExecuteScalar().ToString();

                string REVENUE = @"SELECT count(DISTINCT BidId) + @n as TotalBids, ISNULL (SUM(BidAmount) , 0) as TotalRevenue From Bid";
                SqlCommand cmd = new SqlCommand(REVENUE, con);
                cmd.Parameters.AddWithValue("@n", 0);
                SqlDataReader r = cmd.ExecuteReader();
                if (r.Read())
                {
                    Label3.Text = Convert.ToDecimal(r["TotalRevenue"]).ToString("N2");
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error :" + ex.Message + "';</script>");
               
            }
        }

       
    }
}