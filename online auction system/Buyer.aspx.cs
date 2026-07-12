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
    public partial class Buyer : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\NISHA SONI\source\OneDrive\Documents\Visual Studio 2010\Projects\online auction system\Online Auction System\App_Data\auctionsystem.mdf;Integrated Security=True;User Instance=True ");

        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                BindProducts("");
                LoadProducts("");
                string query = "select ProductID,ProductName,Categorytype,AuctionStartTime,AuctionEndTime,StartingPrice,ProductImage from Product where AuctionEndTime >= GETDATE() OR AuctionStartTime <= GETDATE()" + "order by AuctionStartTime DESC";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                Repeater1.DataSource = dt;
                Repeater1.DataBind();

            }

        }
        private void BindProducts(string searchqry)
        {
            string query = "select ProductID,ProductImage,StartingPrice,ProductName,Categorytype,AuctionStartTime,AuctionEndTime from Product where(@SearchQuery ='' or ProductName Like '%' + @SearchQuery + '%')";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@SearchQuery", searchqry);
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                Repeater1.DataSource = reader;
                Repeater1.DataBind();
                con.Close();
            }
        }
        private void LoadProduct(string category)
        {
            string query;
            if (!string.IsNullOrEmpty(category))
            {

                query = "select ProductID,ProductImage,StartingPrice,ProductName,Categorytype,AuctionStartTime,AuctionEndTime from Product where Categorytype=@Category";
            }
            else
            {
                query = "select ProductID,ProductImage,StartingPrice,ProductName,Categorytype,AuctionStartTime,AuctionEndTime from Product";
            }

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (!string.IsNullOrEmpty(category))
                {

                    cmd.Parameters.AddWithValue("@Category", category);
                }
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {

                    DataTable DT = new DataTable();
                    da.Fill(DT);
                    Repeater1.DataSource = DT;
                    Repeater1.DataBind();

                }
            }
        }
        private void LoadProducts(string category)
        {
            string query;
            if (!string.IsNullOrEmpty(category))
            {

                query = "select ProductID,ProductImage,StartingPrice,ProductName,Categorytype,AuctionStartTime,AuctionEndTime" +
                 "from Product where Categorytype=@Category";
            }
            else
            {
                query = "select ProductID,ProductImage,StartingPrice,ProductName,Categorytype,AuctionStartTime,AuctionEndTime from Product";
            }

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (!string.IsNullOrEmpty(category))
                {

                    cmd.Parameters.AddWithValue("@Category", category);
                }
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    con.Open();
                    DataTable DT = new DataTable();
                    da.Fill(DT);
                    Repeater1.DataSource = DT;
                    Repeater1.DataBind();
                    con.Close();
                }
            }
        }

        protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
        {
            string searchqry = TextBox1.Text;
            BindProducts(searchqry);
        }

        protected void art_btn_Click(object sender, ImageClickEventArgs e)
        {
            string category = art_btn.CommandArgument;
            LoadProduct(category);

        }

        protected void fur_btn_Click(object sender, ImageClickEventArgs e)
        {

            string category = fur_btn.CommandArgument;
            Loadf(category);
        }
        private void Loadf(string category)
        {

            string query;
            if (!string.IsNullOrEmpty(category))
            {

                query = "select ProductID,ProductImage,StartingPrice,Categorytype,ProductName,AuctionStartTime,AuctionEndTime from Product where Categorytype=@Category";
            }
            else
            {
                query = "select ProductID,ProductImage,StartingPrice,ProductName,Categorytype,AuctionStartTime,AuctionEndTime from Product";
            }

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (!string.IsNullOrEmpty(category))
                {

                    cmd.Parameters.AddWithValue("@Category", category);
                }
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable DT = new DataTable();
                    da.Fill(DT);
                    Repeater1.DataSource = DT;
                    Repeater1.DataBind();

                }
            }
        }

        protected void ele_Click(object sender, ImageClickEventArgs e)
        {

            string category = ele.CommandArgument;
            Loadele(category);


        }
        private void Loadele(string category)
        {

            string query;
            if (!string.IsNullOrEmpty(category))
            {

                query = "select ProductID,ProductImage,StartingPrice,ProductName,Categorytype,AuctionStartTime,AuctionEndTime from Product where Categorytype=@Category";
            }
            else
            {
                query = "select ProductID,ProductImage,StartingPrice,ProductName,Categorytype,AuctionStartTime,AuctionEndTime from Product";
            }

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (!string.IsNullOrEmpty(category))
                {

                    cmd.Parameters.AddWithValue("@Category", category);
                }
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable DT = new DataTable();
                    da.Fill(DT);
                    Repeater1.DataSource = DT;
                    Repeater1.DataBind();

                }
            }
        }

        protected void Repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
        {

        }

        protected void others_Click(object sender, ImageClickEventArgs e)
        {

            string category = others.CommandArgument;
            Loadothers(category);


        }
        private void Loadothers(string category)
        {

            string query;
            if (!string.IsNullOrEmpty(category))
            {

                query = "select ProductID,ProductImage,StartingPrice,ProductName,Categorytype,AuctionStartTime,AuctionEndTime from Product where Categorytype=@Category";
            }
            else
            {
                query = "select ProductID,ProductImage,StartingPrice,ProductName,Categorytype,AuctionStartTime,AuctionEndTime from Product";
            }

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (!string.IsNullOrEmpty(category))
                {

                    cmd.Parameters.AddWithValue("@Category", category);
                }
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable DT = new DataTable();
                    da.Fill(DT);
                    Repeater1.DataSource = DT;
                    Repeater1.DataBind();

                }
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Write("<script>alert('Register or Login First After go for Bid.');</script>");
    
        }
    }
}