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
    public partial class AddToCartChild : System.Web.UI.Page
    {
        ConCls obj = new ConCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            
           
            if (!IsPostBack)
            {


                for (int i = 1; i <= 10; i++)
                {
                    DropDownList2.Items.Add(i.ToString());
                    

                }

                string p = "select * from Product_Tab where Product_Id=" + Session["PId"] + "";
                DataSet ds = obj.Fn_Adapter(p);
                DataList1.DataSource = ds;
                DataList1.DataBind();
              
                
            }


        }

        protected void DataList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {
            
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string Uid = "select Login_Id from Login_Tab where Reg_Id=" + Session["regid"] + "";
            string UserId = obj.Fn_Scalar(Uid);
            Session["uid"] =Convert.ToInt32(UserId);

            string p = "select Price from Product_Tab where Product_Id=" + Session["PId"] + "";
            string Price = obj.Fn_Scalar(p);
            

            int quantity =Convert.ToInt32( DropDownList2.SelectedItem.Value);
            int subtotal = quantity * Convert.ToInt32(Price);

            string inc = "insert into Cart_Tab values(" + UserId + "," + Session["PId"] + "," + quantity + "," + subtotal + ",1)";
            obj.Fn_Nonquery(inc);
            Response.Redirect("Order.aspx");
        }

        protected void DropDownList2_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}