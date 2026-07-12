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
    public partial class categoryadd : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\NISHA SONI\source\OneDrive\Documents\Visual Studio 2010\Projects\online auction system\Online Auction System\App_Data\auctionsystem.mdf;Integrated Security=True;User Instance=True");
     
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                generatecatid();
            }

        }
        private void generatecatid()
          {
        try {
          string query = "SELECT TOP 1 CategoryID FROM CategoryType ORDER BY CategoryID DESC ";

                SqlCommand cmdMaxId = new SqlCommand(query, con);
                con.Open();
                object result = cmdMaxId.ExecuteScalar();
                string newCategoryId;
                if (result != null)
                {

                    string lastCategoryId = result.ToString();
                    int lastNumber = int.Parse(lastCategoryId.Substring(3));
                    int newNumber = lastNumber + 1;
                    newCategoryId = "CAT" + newNumber.ToString("D2");
                }
                else
                {
                    newCategoryId = "CAT01";
                }
                catid.Text = newCategoryId;
        }
            catch(Exception ex)
        {
            Response.Write("<script>alert('Category Add Successfully');</script>");
            }
            finally {
            con.Close();
        }
        }
              
        protected void Button1_Click1(object sender, EventArgs e)
        {

          try {
              con.Open();
              string query ="Insert into CategoryType (CategoryID ,Categorytype) values (@CategoryID,@Categorytype)";
              SqlCommand cmd = new SqlCommand(query, con);                                                                               

                cmd.Parameters.AddWithValue("@CategoryID",catid.Text.Trim());
                cmd.Parameters.AddWithValue("@Categorytype", DropDownList1.SelectedValue);
                
                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('Category Add Successfully');</script>");
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error :" + ex.Message + "';</script>");
            }
            finally
            {

                con.Close();

            }
        }

        protected void Menu1_MenuItemClick1(object sender, MenuEventArgs e)
        {

        }

        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void catid_TextChanged(object sender, EventArgs e)
        {

        }
    }
}
