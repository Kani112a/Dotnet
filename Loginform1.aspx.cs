using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

namespace Student_Registration
{
    public partial class Loginform1 : System.Web.UI.Page
    {
        string sqlconn = ConfigurationManager.ConnectionStrings["sqlconn"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            LoadData();
        }

        public void LoadData()
        {
            using (SqlConnection con = new SqlConnection(sqlconn))
            {
                SqlCommand comm = new SqlCommand("Select * from Userlogin", con);
                SqlDataAdapter d = new SqlDataAdapter(comm);
                DataTable dt = new DataTable();
                d.Fill(dt);
            }

        }

        protected void btnlogin_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection("Data Source=localhost;Initial Catalog=coursemanager;Integrated Security=True"))
                {
                    con.Open();
                    SqlCommand comm = new SqlCommand("Select count(*) from Userlogin where username='"+ txtusername.Text.Trim()+"' and password='"+ txtpassword.Text.Trim()+"'",con);
                    //SqlDataReader dr = comm.ExecuteReader();
                    //DataTable dt = new DataTable();
                    //dt.Load(dr);
                    int count = (int)comm.ExecuteScalar();
                    if (count > 0)
                    {
                        string registrationQuery = "SELECT RegistrationID,Name FROM Studentmaster WHERE username='"+ txtusername.Text.Trim()+"' ";
                        SqlCommand registrationComm = new SqlCommand(registrationQuery, con);
                        object registrationID = registrationComm.ExecuteScalar();

                        if (registrationID != null)
                        {
                            Session["Name"] = txtusername.Text.Trim();
                            Session["RegistrationID"] = registrationID.ToString();
                            Response.Redirect("~/Loginredirect.aspx");
                        }
                        else
                        {
                            lblmessage.Text="RegistartionID not found";
                        }
                    }
                    else
                    {
                        lblmessage.Text = "Your username or password is incorrect";
                    }
                    con.Close();
                }
            }
            catch (Exception ex)
            {
                string ii= ex.Message;
            }
        }


        protected void btnnewreg_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/New Registration form.aspx");

        }
    }
}