using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Student_Registration
{
    public partial class CourseRegistration : System.Web.UI.Page
    {
        String sqlconn = ConfigurationManager.ConnectionStrings["Sqlconn"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            { 
            Loadcoursename();
            }
            if (Session["RegistrationID"] != null)
            {
                lblRegisterID.Text = Session["RegistrationID"].ToString();
            }
        }

        public void Loadcoursename()
        {
            using (SqlConnection con = new SqlConnection(sqlconn))
            {
                SqlCommand cmd = new SqlCommand("SELECT Coursecode, coursename FROM coursemaster", con);
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                DataTable dt = new DataTable();
                dt.Load(reader);
                ddlcoursename.DataSource = dt;
                //ddlcoursename.DataTextField = "coursename";
                //ddlcoursename.DataValueField = "Coursecode";
                ddlcoursename.DataBind();
                con.Close();
            }
        }

        private void LoadCourseDuration(string courseCode)
        {
            try
            {
                // string code = ddlcoursename.SelectedValue.Trim();

                using (SqlConnection con = new SqlConnection(sqlconn))
                {
                    SqlCommand cmd = new SqlCommand("SELECT Duration FROM coursemaster WHERE Coursecode = '" + ddlcoursename.SelectedValue.Trim() + "'", con);
                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    if (reader.Read())
                    {                      
                        txtduration.Text = reader["Duration"].ToString();
                    }
                    con.Close();
                }
            }
            catch (Exception)
            { 
            
            }

        }

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            try
            {
                string courseregistrationdate = Convert.ToDateTime(txtcourseregistrationdate.Text.Trim()).ToString("yyyy-MM-dd");
                SqlConnection conn = new SqlConnection(sqlconn);
                SqlCommand comm = new SqlCommand("Insert into courseregistration(RegisterID,Coursecode,courseregistrationdate)values('" + txtregid.Text.Trim() + "','" + ddlcoursename.SelectedValue + "','" + courseregistrationdate + "')", conn);
                SqlDataAdapter d = new SqlDataAdapter(comm);
                DataTable dt = new DataTable();
                d.Fill(dt);
            }
            catch (Exception ex)
            {
                string msg = ex.Message;
            }
        }

        protected void btnback_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Loginredirect.aspx");
        }

        protected void ddlcoursename_SelectedIndexChanged(object sender, EventArgs e)
        {
            string selectedCourseCode = ddlcoursename.SelectedValue;
            LoadCourseDuration(selectedCourseCode);
        }
    }
}