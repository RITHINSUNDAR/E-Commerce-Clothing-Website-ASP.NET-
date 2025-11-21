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
    public partial class Site1 : System.Web.UI.MasterPage
    {
        ConCls obj = new ConCls();
        protected void Page_Load(object sender, EventArgs e)
        {
        //    if (!IsPostBack) { 
        //    string p = "select Name from Product_Tab";
        //    DataSet ds = obj.Fn_Adapter(p);
        //    GridView1.DataSource = ds;
        //    GridView1.DataBind();
           //}
        }
    }
}