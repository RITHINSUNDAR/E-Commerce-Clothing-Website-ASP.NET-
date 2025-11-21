using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Ecommerce
{
    public partial class child1 : System.Web.UI.Page
    {
        ConCls obj = new ConCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
               
                string p = "select * from Category_Tab";
               DataSet ds= obj.Fn_Adapter(p);
                DataList1.DataSource = ds;
                DataList1.DataBind();
                
                
            }

        }

        protected void DataList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void ImageButton1_Command(object sender, CommandEventArgs e)
        {
            
            int getid = Convert.ToInt32(e.CommandArgument);
            Session["catid"] = getid;
           // Label3.Text = getid.ToString();
            Response.Redirect("ViewProductChild.aspx");
        }

        protected void DataList1_SelectedIndexChanged1(object sender, EventArgs e)
        {

        }

        protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
        {
            Response.Redirect("AllProductChild.aspx");
        }

        protected void ImageButton1_Command1(object sender, CommandEventArgs e)
        {

            int getid = Convert.ToInt32(e.CommandArgument);
            Session["catid"] = getid;
            // Label3.Text = getid.ToString();
            Response.Redirect("ViewProductChild.aspx");

        }

        protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
        {

        }
    }
}