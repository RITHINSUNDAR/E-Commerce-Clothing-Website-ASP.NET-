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
    public partial class AddCategory : System.Web.UI.Page
    {
        ConCls obj = new ConCls();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string ph = "~/photo/" + FileUpload1.FileName;
            FileUpload1.SaveAs(MapPath(ph));

            string p = "insert into Category_Tab values('" + TextBox1.Text + "','" + TextBox2.Text + "','" + ph + "','" + TextBox3.Text + "')";
            int i = obj.Fn_Nonquery(p);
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