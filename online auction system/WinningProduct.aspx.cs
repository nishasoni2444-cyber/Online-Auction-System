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
    public partial class WinningProduct : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\NISHA SONI\source\OneDrive\Documents\Visual Studio 2010\Projects\online auction system\Online Auction System\App_Data\auctionsystem.mdf;Integrated Security=True;User Instance=True");
        

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProducts();
                
            }
        }

        private void LoadProducts()
        {
            try
            {

                con.Open();
                SqlCommand cmd = new SqlCommand("select DISTINCT ProductName from Winners", con);
                SqlDataReader r = cmd.ExecuteReader();
                productdl.Items.Clear();
                productdl.Items.Add("--Select Product--");

                while (r.Read())
                {
                    productdl.Items.Add(r["ProductName"].ToString());

                }
                con.Close();
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error loading Products: " + ex.Message + " ');</script>");
            }

        }
        

        protected void Menu1_MenuItemClick(object sender, MenuEventArgs e)
        {

        }

        protected void productdl_SelectedIndexChanged(object sender, EventArgs e)
        {
             if(productdl.SelectedIndex > 0)
            {
                 string selectedProduct = productdl.SelectedValue;
                 LoadWinner(selectedProduct);
                 LoadPastBidders(selectedProduct);
                }
              }
        private void LoadWinner(string productname)
        {
            con.Open();
            string q = "select top 1 FullName,BidAmount,BidTime from Bid where ProductName=@ProductName order by BidAmount DESC";
            SqlCommand cmd = new SqlCommand(q, con);
            cmd.Parameters.AddWithValue("@ProductName", productname);
            SqlDataReader r = cmd.ExecuteReader();
            if (r.Read())
            {
                lblWinner.Text = r["FullName"].ToString();
                lblBid.Text = Convert.ToDecimal(r["BidAmount"]).ToString("F2");
                lblan.Text = Convert.ToDateTime(r["BidTime"]).ToString("dd MM yyyy");

            }
            else
            {

                lblWinner.Text = "No bids yet.";
                lblBid.Text = "0";
                lblan.Text = "-";
            }
            con.Close();
        }
       
        

          private void LoadPastBidders(string productname)
        {
            try
            {
          
                 con.Open();
                string query = "Select top 1 FullName,BidAmount,BidTime from Bid WHERE ProductName = @ProductName order by BidAmount DESC";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@ProductName", productname);

              
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt =new DataTable();
                da.Fill(dt);
                  gvBidders.DataSource = dt;
                  gvBidders.DataBind();
                con.Close();
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error loading Bidders: " + ex.Message + " ');</script>");
            }
        }
       
              
        protected void gvBidders_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}