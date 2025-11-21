using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Ecommerce
{
    public partial class Login_page : System.Web.UI.Page
    {
        ConCls obj = new ConCls();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string p = "select count(Reg_Id) from Login_Tab where Username='" + TextBox1.Text + "'And Password='" + TextBox2.Text + "'";
            string i = obj.Fn_Scalar(p);

            if (i == "1")
            {
                string regid = "select Reg_Id from Login_Tab where  Username='" + TextBox1.Text + "'And Password='" + TextBox2.Text + "'";
                string id=obj.Fn_Scalar(regid);
                Session["regid"] = id;

                string c = "select Log_Type from Login_Tab  where Username='" + TextBox1.Text + "'And Password='" + TextBox2.Text + "'";
                string typ = obj.Fn_Scalar(c);

                if (typ == "Admin")
                {
                    Response.Redirect("AdminHome.aspx");

                }
                else if (typ == "user")
                {
                    Response.Redirect("child1.aspx");
                }
            }


            //if (i == "1")
            //{
            //    Label1.Text = "sucessfull";
            //}
            //else
            //{
            //    Label1.Text = "invalid";
            //}

            
        }
    }
}