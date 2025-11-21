using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

namespace Ecommerce
{
    public partial class EditCategory : System.Web.UI.Page
    {
        ConCls obj = new ConCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                               BindGrid();

            }
        }

        protected void GridView1_SelectedIndexChanging(object sender, GridViewSelectEventArgs e)
        {
            GridViewRow rw = GridView1.Rows[e.NewSelectedIndex];
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);
            string p = "delete from Category_Tab Where Category_Id=" + id + "";
            obj.Fn_Nonquery(p);
            GridView1.EditIndex = -1;
            BindGrid();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            BindGrid();
        }
        private void BindGrid()
        {
            string query = "SELECT * FROM Category_Tab";
            DataSet ds = obj.Fn_Adapter(query);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            BindGrid();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {

            int id = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);
            TextBox txtCategoryName = (TextBox)GridView1.Rows[e.RowIndex].Cells[3].Controls[0];
            string newCategoryName = txtCategoryName.Text.Trim();

            string p = "update Category_Tab set Category_Name='"+newCategoryName+"' where Category_Id="+id+" ";
            obj.Fn_Nonquery(p);

            TextBox txtCategoryDescription = (TextBox)GridView1.Rows[e.RowIndex].Cells[4].Controls[0];
            string newCategoryDescription = txtCategoryDescription.Text.Trim();

            string a = "update Category_Tab set Category_Description='" + newCategoryDescription + "' where Category_Id=" + id + " ";
            obj.Fn_Nonquery(a);



            Image oldimg = (Image)GridView1.Rows[e.RowIndex].FindControl("Image2");

            string img =  oldimg!=null? oldimg.ImageUrl:"";
           FileUpload f = (FileUpload)GridView1.Rows[e.RowIndex].FindControl("FileUpload1");
           
            if (f != null && f.HasFile)
            {
                 img = "~/photo/" + f.FileName;
                f.SaveAs(MapPath(img));
            }
            string s = "update Category_Tab set Category_Image='" + img + "' where Category_Id=" + id + "";
            obj.Fn_Nonquery(s);



            TextBox txtstatus = (TextBox)GridView1.Rows[e.RowIndex].Cells[6].Controls[0];
            string newstatus = txtstatus.Text.Trim();

            string d = "update Category_Tab set Category_Status='" + newstatus + "' where Category_Id=" + id + " ";
            obj.Fn_Nonquery(d);

            GridView1.EditIndex = -1;
            BindGrid();

        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void FileUpload1_DataBinding(object sender, EventArgs e)
        {
           

        }
    }
}