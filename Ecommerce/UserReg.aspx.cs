using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Ecommerce
{
    public partial class UserReg : System.Web.UI.Page
    {
        ConCls obj = new ConCls();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string p = "select count(Reg_Id) from Login_Tab";
            string id = obj.Fn_Scalar(p);
            int getid = 0;
            if (id == "")
            {
                getid = 1;

            }
            else
            {
                int newgetid = Convert.ToInt32(id);
                getid = newgetid + 1;
            }

            string inc = "insert into User_Reg values(" + getid + ",'" + TextBox1.Text + "','" + TextBox2.Text + "','" + TextBox3.Text + "'," + TextBox4.Text + ",'"+TextBox5.Text+"',"+TextBox6.Text+",'Active')";
            int i = obj.Fn_Nonquery(inc);
            if (i == 1)
            {
                string inclog = "insert into Login_Tab values(" + getid + ",'" + TextBox7.Text + "','" + TextBox8.Text + "','user')";
                int j = obj.Fn_Nonquery(inclog);

                if (i == 1 && j == 1)
                {
                    Label1.Text = "inserted";
                }


            }
            else
            {
                Label1.Text = "Invalid Entry";

            }


        }
    }
}