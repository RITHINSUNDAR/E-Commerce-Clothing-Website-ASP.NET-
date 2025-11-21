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
    public partial class AllProductChild : System.Web.UI.Page
    {
        ConCls obj = new ConCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string p = "select * from Product_Tab";
                DataSet ds = obj.Fn_Adapter(p);
                DataList1.DataSource = ds;
                DataList1.DataBind();
            }

        }
    }
}