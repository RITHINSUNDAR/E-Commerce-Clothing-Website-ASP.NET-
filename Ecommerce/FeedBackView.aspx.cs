using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Text;

namespace Ecommerce
{
    public partial class FeedBackView : System.Web.UI.Page
    {
        ConCls obj = new ConCls();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string p = "select * from FeedBack_Tab ";
                 DataSet ds= obj.Fn_Adapter(p);
                GridView1.DataSource = ds;
                GridView1.DataBind();
            }
        }
        public void BindData()
        {
            string p = "select * from FeedBack_Tab ";
            DataSet ds = obj.Fn_Adapter(p);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }
        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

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

            TextBox reply = (TextBox)GridView1.Rows[e.RowIndex].Cells[4].Controls[0];
            string Replay = reply.Text.Trim();
            TextBox status = (TextBox)GridView1.Rows[e.RowIndex].Cells[6].Controls[0];
            string Status = status.Text.Trim();


            string up = "update FeedBack_Tab set ReplayMsg='" +Replay+"', FeedBackStatus='" + Status + "' where UserId="+id+"";
            obj.Fn_Nonquery(up);

            GridView1.EditIndex = -1;
            BindData();

           


        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Panel1.Visible = true;
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            string p = "select U.Email,F.ReplayMsg from Feedback_Tab F JOIN User_Reg U ON U.User_Id = F.UserId where F.FeedBackStatus='replay'";
            SqlDataReader dr = obj.Fn_Reader(p);
            List<(string Email, string ReplayMsg)> lsobj = new List<(string Email, string ReplayMsg)>();
            while (dr.Read())
            {
                String email =dr["Email"].ToString();
                string Rply = dr["ReplayMsg"].ToString();


                lsobj.Add((email, Rply));
            }

            foreach (var item in lsobj)
            {
                string to = item.Email; //To address    
                string from = TextBox1.Text; //From address    
                MailMessage message = new MailMessage(from, to);

                string mailbody = item.ReplayMsg;
                message.Subject = "Feedback Replay Message";
                message.Body = mailbody;
                message.BodyEncoding = Encoding.UTF8;
                message.IsBodyHtml = true;
                SmtpClient client = new SmtpClient("smtp.gmail.com", 587); //Gmail smtp    
                System.Net.NetworkCredential basicCredential1 = new
                System.Net.NetworkCredential(TextBox1.Text, TextBox2.Text);
                client.EnableSsl = true;
                client.UseDefaultCredentials = false;
                client.Credentials = basicCredential1;
                try
                {
                    client.Send(message);
                }

                catch (Exception ex)
                {
                    throw ex;


                }
        }

        }
    }
    
}