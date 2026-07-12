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
    public partial class AuctionManagement : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\NISHA SONI\source\OneDrive\Documents\Visual Studio 2010\Projects\online auction system\Online Auction System\App_Data\auctionsystem.mdf;Integrated Security=True;User Instance=True");
     
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProduct();
                Loadwinners();
            }
        }
        private void LoadProduct()
        {
            con.Open();
            SqlCommand cmd = new SqlCommand("select DISTINCT ProductName from Bid", con);
            SqlDataReader r = cmd.ExecuteReader();
            productdl.Items.Clear();
            productdl.Items.Add("--Select Product--");

            while (r.Read())
            {
                productdl.Items.Add(r["ProductName"].ToString());

            }
            con.Close();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (productdl.SelectedIndex > 0 && lblwinner.Text != "No bids yet.")
            {
                con.Open();
                string q = "insert into Winners(ProductName,WinnerName,WinningBid,AnnouncementDate) values (@ProductName,@WinnerName,@WinningBid,@AnnouncementDate)";
                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@ProductName", productdl.SelectedValue);
                cmd.Parameters.AddWithValue("@WinnerName", lblwinner.Text);
                cmd.Parameters.AddWithValue("@WinningBid", lblbid.Text);
                cmd.Parameters.AddWithValue("@AnnouncementDate", DateTime.Now);
                cmd.ExecuteNonQuery();
                con.Close();
                Response.Write("<script>alert('Winner Announced Successfully!');</script>");
                Loadwinners();
            }
            else
            {
                Response.Write("<script>alert('Please select a product and ensure there are bids!');</script>");
            }
        
        }

        protected void productdl_SelectedIndexChanged(object sender, EventArgs e)
        {
            if(productdl.SelectedIndex > 0)
            {
                gethbidder(productdl.SelectedValue);
                }
              }
             private void gethbidder(string productName)
              {   
            con.Open();
            string q = "select top 1 FullName,BidAmount from Bid where ProductName=@ProductName order by BidAmount DESC";
            SqlCommand cmd = new SqlCommand(q, con);
            cmd.Parameters.AddWithValue("@ProductName", productName);
            SqlDataReader r = cmd.ExecuteReader();
            if (r.Read())
            {
                lblwinner.Text = r["FullName"].ToString();
                lblbid.Text = Convert.ToDecimal(r["BidAmount"]).ToString("F2");
            }
            else
            {

                lblwinner.Text = "No bids yet.";
                lblbid.Text = "0";
            }
            con.Close();
        }
    
            private void Loadwinners()
            {
                try
                {
                    con.Open();
                    string q = "select * from Winners order by AnnouncementDate Desc";
                    SqlCommand cmd = new SqlCommand(q, con);

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                }
                catch (Exception ex)
                {
                    Response.Write("<script>alert('Error loading winners:" + ex.Message + " ');</script>");
                }
                finally
                {
                    con.Close();
                }

        }

            protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
            {

            }
    }
}