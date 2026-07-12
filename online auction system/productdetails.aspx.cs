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
    public partial class productdetails : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\NISHA SONI\source\OneDrive\Documents\Visual Studio 2010\Projects\online auction system\Online Auction System\App_Data\auctionsystem.mdf;Integrated Security=True;User Instance=True");
        private string productId;
        protected void Page_Load(object sender, EventArgs e)
        {
             productId = Request.QueryString["ProductName"];
            if (!string.IsNullOrEmpty(productId))
            {
                  Loadproductdetails(productId);
                  lblCurrentHighestBid.Text = GetCurrentHighestBid(productId).ToString();
        
                }
            
            else
            {
                Response.Write("<script>alert('Invalid Product Name');</script>");
            }
        }

     private void Loadproductdetails(string productId)   
     {
         con.Open();
            string query = "select * from Product where ProductName=@ProductName";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@ProductName", productId);
           
            SqlDataReader r = cmd.ExecuteReader();
            if (r.Read())
            {
                img.ImageUrl = r["ProductImage"].ToString();
                ProductName.Text = r["ProductName"].ToString();
                lblCategory.Text = r["CategoryType"].ToString();
                lblDescription.Text = r["Description"].ToString();
                lblStartingPrice.Text = r["StartingPrice"].ToString();
                lblAuctionEndTime.Text = Convert.ToDateTime(r["AuctionEndTime"]).ToString("dd MMM yyyy hh:mm tt");
              
                con.Close();
             
               }
        }
        private decimal  GetCurrentHighestBid(string productId)
        {
            decimal highestBid = 0;
            try
            {
                con.Open();
                string query = "select MAX(BidAmount) from Bid where ProductName=@ProductName";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@ProductName", productId);
                object result = cmd.ExecuteScalar();
                if (result != DBNull.Value && result != null)
                {
                    highestBid = Convert.ToDecimal(result);
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error fetching highest Bid:" + ex.Message + ". ');</script>");
            }
            finally
            {
                con.Close();
            }
                    return highestBid;
                }

        protected void Button1_Click(object sender, EventArgs e)
        {
            decimal bidamount;
            if (!decimal.TryParse(txtamount.Text, out bidamount) || bidamount <= 0)
            {
                Response.Write("<script>alert('Invalid bid amount. please enter a valid number');</script>");
                return;
            }

              decimal startingPrice = 0;
              if (!decimal.TryParse(lblStartingPrice.Text.Trim(), out startingPrice))
          
            {
                Response.Write("<script>alert('Error fetching starting price');</script>");
                return;
            }

             decimal currentHighestBid = GetCurrentHighestBid(productId);
            if(bidamount < startingPrice)
            {
                Response.Write("<script>alert('Bid amount must be at least" + startingPrice + ".');</script>");
                return;
            }

            if(bidamount <= currentHighestBid)
            {
                Response.Write("<script>alert('Bid amount must be greater than the current highest bid of " + currentHighestBid + ".');</script>");
                return;
            }
            DateTime Auctionendtime;
            if (!DateTime.TryParse(lblAuctionEndTime.Text.Trim(), out Auctionendtime))
            {
                Response.Write("<script>alert('Error fetching Auction End Time.');</script>");
                return;
            }
            if (DateTime.Now > Auctionendtime)
            {
                Response.Write("<script>alert('Auction Ended.');</script>");
                return;

            }
              string query = "insert into Bid(ProductName,BidAmount,BidTime,FullName) values(@ProductName,@BidAmount,@BidTime,@FullName)";
                try {
                     con.Open();
                    SqlCommand cmd = new SqlCommand(query, con);
                 
                cmd.Parameters.AddWithValue("@ProductName", productId);
                cmd.Parameters.AddWithValue("@BidAmount", bidamount);
                 cmd.Parameters.AddWithValue("@BidTime", DateTime.Now);
                 cmd.Parameters.AddWithValue("@FullName", name.Text);
                 
                    cmd.ExecuteNonQuery();
                    Response.Write("<script>alert('Bid placed Successfully!');</script>");
              
                }
               
               catch(Exception ex)
                {
                     Response.Write("<script>alert('Error placing Bid: " + ex.Message + " ');</script>");
            
                 }
                txtamount.Text="";
                
        }
        

        protected void img_Click(object sender, ImageClickEventArgs e)
        {

        }
        }
    }
