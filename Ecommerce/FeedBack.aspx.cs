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
    public partial class FeedBack : System.Web.UI.Page
    {
        ConCls obj = new ConCls();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            //string Uid = "select Reg_Id from Login_Tab where Reg_Id=" + Session["regid"] + "";
            //string UserId = obj.Fn_Scalar(Uid);
            //Session["uid"] = Convert.ToInt32(UserId);

            string p = "insert into FeedBack_Tab values('" + Session["regid"] + "','" + TextBox1.Text + "',' ','" + DateTime.Now.ToString() + "','send')";
            int r=obj.Fn_Nonquery(p);
            if (r == 1)
            {
                Label2.Text = "Submited";
            }
            else
            {
                Label2.Text = "Not Submited";
            }


        }
    }
}