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
    public partial class Categorymgt : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\NISHA SONI\source\OneDrive\Documents\Visual Studio 2010\Projects\online auction system\Online Auction System\App_Data\auctionsystem.mdf;Integrated Security=True;User Instance=True");
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadData();
                generatecatid();
            }

        }
        private void LoadData()
        {
            con.Open();
            SqlDataAdapter DA = new SqlDataAdapter("Select * from CategoryType", con);
            DataTable dt = new DataTable();
            DA.Fill(dt);
            GridView1.DataSource = dt;
            GridView1.DataBind();
            con.Close();

        }
        private void generatecatid()
        {
            try
            {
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
            catch (Exception ex)
            {
                Response.Write("<script>alert('Category Add Successfully');</script>");
            }
            finally
            {
                con.Close();
            }
        }

        protected void Button1_Click1(object sender, EventArgs e)
        {
            string categoryType = ddlCategoryType.SelectedValue;
            con.Open();
            string query = "insert into CategoryType (CategoryID,Categorytype) values (@CategoryID,@Categorytype)";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@CategoryID", catid.Text.Trim());
            cmd.Parameters.AddWithValue("@Categorytype", categoryType);
            cmd.ExecuteNonQuery();
            con.Close();
            LoadData();

        }

        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            LoadData();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            string categoryID = GridView1.DataKeys[e.RowIndex].Value.ToString();
            con.Open();
            string query = "Delete from CategoryType where CategoryID = @CategoryID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@CategoryID", categoryID);
            cmd.ExecuteNonQuery();
            con.Close();
            LoadData();

        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            LoadData();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            string categoryid = GridView1.DataKeys[e.RowIndex].Value.ToString();
            DropDownList ddlCategoryType = (DropDownList)GridView1.Rows[e.RowIndex].FindControl("ddlCategoryType");
            string q = "update CategoryType set Categorytype=@Categorytype where CategoryID = @CategoryID";
            using (SqlCommand cmd = new SqlCommand(q, con))
            {
                cmd.Parameters.AddWithValue("@Categorytype", ddlCategoryType.SelectedValue);
                cmd.Parameters.AddWithValue("@CategoryID", categoryid);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
            GridView1.EditIndex = -1;
            LoadData();


        }

    }
}