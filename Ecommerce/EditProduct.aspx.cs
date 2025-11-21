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
    public partial class EditProduct : System.Web.UI.Page
    {
        ConCls obj = new ConCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {

                BindData();
            }
        }
        public void BindData()
        {
            string p = "select * from Product_Tab";
            DataSet ds=  obj.Fn_Adapter(p);
            GridView1.DataSource = ds;
            GridView1.DataBind();

        
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);
            string p = "delete from Product_Tab where Product_Id= " + id + "";
            obj.Fn_Nonquery(p);
            GridView1.EditIndex = -1;
            BindData();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            BindData();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            BindData();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int id = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);

            TextBox name = (TextBox)GridView1.Rows[e.RowIndex].Cells[2].Controls[0];
            string newname = name.Text.Trim();

            TextBox price = (TextBox)GridView1.Rows[e.RowIndex].Cells[3].Controls[0];
            int newprice =Convert.ToInt32( price.Text.Trim());

            TextBox Description = (TextBox)GridView1.Rows[e.RowIndex].Cells[4].Controls[0];
            string newdesc = Description.Text.Trim();

            //TextBox image = (TextBox)GridView1.Rows[e.RowIndex].Cells[7].Controls[0];
            //string newimage = image.Text.Trim();

            Image oldimg = (Image)GridView1.Rows[e.RowIndex].FindControl("Image2");

            string img = oldimg!=null?oldimg.ImageUrl:"";
            FileUpload f = (FileUpload)GridView1.Rows[e.RowIndex].FindControl("FileUpload1");
            if (f != null && f.HasFile)
            {
                img = "~/photo/" + f.FileName;
                f.SaveAs(MapPath(img));
            }



            TextBox stock = (TextBox)GridView1.Rows[e.RowIndex].Cells[6].Controls[0];
            string newstock = stock.Text.Trim();

            TextBox status = (TextBox)GridView1.Rows[e.RowIndex].Cells[7].Controls[0];
            string newstatus= status.Text.Trim();

            string update = "update Product_Tab set Name='" + newname + "',Price=" + newprice + ",Description='" + newdesc + "',Image='" + img + "',Stock='" + newstock + "',Status='" + newstatus + "' where Product_Id="+id+"";
            obj.Fn_Nonquery(update);

            GridView1.EditIndex = -1;
            BindData();

        }
    }
}