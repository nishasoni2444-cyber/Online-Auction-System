using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.IO;
namespace Online_Auction_System
{
    public partial class productadd : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\NISHA SONI\source\OneDrive\Documents\Visual Studio 2010\Projects\online auction system\Online Auction System\App_Data\auctionsystem.mdf;Integrated Security=True;User Instance=True");
        protected void Page_Load(object sender, EventArgs e)
        {
            string query = "select  * from Product";
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            gvProducts.DataSource = dt;
            gvProducts.DataBind();
        } 
        protected void Button1_Click(object sender, EventArgs e)
        {
            try
            {
                con.Open();
                DateTime auctionStarttime = DateTime.Parse(stime.Text.TrimEnd());
                DateTime currentTime = DateTime.Now;
                if (auctionStarttime < currentTime)
                {
                    Response.Write("<script>alert('Error: Auction Start Time cannot be in past. Please select a Future Date.');</script>");
                    return;
                }

                string insertProductQuery = "Insert into Product (ProductID,ProductName,CategoryID,Categorytype,Description,ProductImage,AuctionStartTime,AuctionEndTime,StartingPrice) values (@ProductID,@ProductName,@CategoryID,@Categorytype,@Description,@ProductImage,@AuctionStartTime,@AuctionEndTime,@StartingPrice)";

                using (SqlCommand cmdIn = new SqlCommand(insertProductQuery, con))
                {
                    string productid = " select top 1 ProductID from Product order by ProductID DESC";
                    string newProductId;
                    using (SqlCommand cmdMaxProductId = new SqlCommand(productid, con))
                    {
                        object productResult = cmdMaxProductId.ExecuteScalar();
                        if (productResult != null)
                        {
                            string lastProductId = productResult.ToString();
                            int lastnumber = int.Parse(lastProductId.Substring(2));
                            int newnumber = lastnumber + 1;
                            newProductId = "PR" + newnumber.ToString("D2");
                        }
                        else
                        {
                            newProductId = "PR01";
                        }
                    }
                    cmdIn.Parameters.AddWithValue("@ProductID", newProductId);
                    cmdIn.Parameters.AddWithValue("@ProductName", proname.Text);
                    cmdIn.Parameters.AddWithValue("@CategoryID", catid.SelectedValue);
                    cmdIn.Parameters.AddWithValue("@Categorytype", DropDownList2.SelectedValue);
                    cmdIn.Parameters.AddWithValue("@Description", area.Text);
                    cmdIn.Parameters.AddWithValue("@ProductImage",uploadimage());

                    cmdIn.Parameters.AddWithValue("@AuctionStartTime", DateTime.Parse(stime.Text));
                    cmdIn.Parameters.AddWithValue("@AuctionEndTime", DateTime.Parse(etime.Text));

                    cmdIn.Parameters.AddWithValue("@StartingPrice", decimal.Parse(sprice.Text));
                    cmdIn.ExecuteNonQuery();
                    Response.Write("<script>alert('Product added Successfully! Product ID: " + newProductId + " ');</script>");
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error:" + HttpUtility.HtmlEncode(ex.Message) + " ');</script>");
                con.Close();
            }
        }

        private string uploadimage()
        {
            if (FileUpload1.HasFile)
            {

                string filename = Guid.NewGuid().ToString() + Path.GetExtension(FileUpload1.FileName);
                string save = "~/uploads/" + filename;
                FileUpload1.SaveAs(Server.MapPath(save));
                return save;
            }return string.Empty;
        }




             
                        
                    

        protected void Button2_Click(object sender, EventArgs e)
        {

        }

        protected void catid_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void Menu1_MenuItemClick(object sender, MenuEventArgs e)
        {

        }

        protected void SqlDataSource1_Selecting(object sender, SqlDataSourceSelectingEventArgs e)
        {

        }

        protected void SqlDataSource2_Selecting(object sender, SqlDataSourceSelectingEventArgs e)
        {

        }

        protected void proname_TextChanged(object sender, EventArgs e)
        {

        }

        protected void proid_TextChanged(object sender, EventArgs e)
        {

        }

        protected void gvProducts_SelectedIndexChanged(object sender, EventArgs e)
        {
            
        }
    }
}