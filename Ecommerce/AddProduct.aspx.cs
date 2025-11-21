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
    public partial class AddProduct : System.Web.UI.Page
    {
        ConCls obj = new ConCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string p = "select * from Category_Tab";
                DataSet ds = obj.Fn_Adapter(p);
                DropDownList1.DataSource = ds;
                DropDownList1.DataTextField = "Category_Name";
                DropDownList1.DataValueField = "Category_Id";
                DropDownList1.Items.Insert(0,"available");
   
                DropDownList1.DataBind();
            }
        }

        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string p = "~/photo/" + FileUpload1.FileName;
            FileUpload1.SaveAs(MapPath(p));

            string j = "select Category_Id from Category_Tab where Category_Name='" + DropDownList1.SelectedItem.Text + "'";
            string id = obj.Fn_Scalar(j);
          int Id=  Convert.ToInt32(id);

            string ins = "insert into Product_Tab values("+Id+",'" + TextBox2.Text + "'," + TextBox3.Text + ",'" + TextBox4.Text + "','" + p + "','" + TextBox5.Text + "','" + TextBox6 + "')";
            int i = obj.Fn_Nonquery(ins);
            if (i == 1)
            {
                Label1.Text = "inserted";

            }
            else
            {
                Label1.Text = "invalid";
            }

        }
    }
}