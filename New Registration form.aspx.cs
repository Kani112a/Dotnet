using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Drawing;
using System.Configuration;

namespace Student_Registration
{
    public partial class New_Registration_form : System.Web.UI.Page
    {
        string sqlconn = ConfigurationManager.ConnectionStrings["sqlconn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Calendardob.Visible = false;
                LoadData();
                ddldistrictname.DataSource = Getdata("spgetmstdistrict", null);
                ddldistrictname.DataBind();
                ListItem lidistrict = new ListItem("Select district", "-1");
                ddldistrictname.Items.Insert(0, lidistrict);
                ListItem litaluk = new ListItem("Select taluk", "-1");
                ddltalukname.Items.Insert(0, litaluk);
                ddltalukname.Enabled = false;

            }
        }
        public void LoadData()
        {
            using (SqlConnection con = new SqlConnection(sqlconn))
            {
                SqlCommand comm = new SqlCommand("Select * from studentmaster", con);
                SqlDataAdapter d = new SqlDataAdapter(comm);
                DataTable dt = new DataTable();
                d.Fill(dt);
            }

        }

        private DataSet Getdata(String SPname, SqlParameter SPparameter)
        {
            String CS = ConfigurationManager.ConnectionStrings["sqlconn"].ConnectionString;
            SqlConnection con = new SqlConnection(CS);
            SqlDataAdapter da = new SqlDataAdapter(SPname, con);
            da.SelectCommand.CommandType = CommandType.StoredProcedure;
            if (SPparameter != null)
            {
                da.SelectCommand.Parameters.Add(SPparameter);
            }
            DataSet ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        //public void LoadDistricts()
        //{
        //    using (SqlConnection con = new SqlConnection("Data source=localhost;Initial Catalog=coursemanager;Integrated Security=True"))
        //    {
        //        SqlCommand cmd = new SqlCommand("SELECT Districtcode, Districtname FROM msttaluk", con);
        //        con.Open();
        //        ddldistrictname.DataSource = cmd.ExecuteReader();
        //        ddldistrictname.DataTextField = "Districtname";
        //        ddldistrictname.DataValueField = "Districtcode";
        //        ddldistrictname.DataBind();
        //        con.Close();
        //    }
        //}

        //private void LoadTaluks()
        //{
        //    using (SqlConnection con = new SqlConnection("Data source=localhost;Initial Catalog=coursemanager;Integrated Security=True"))
        //    {
        //        SqlCommand cmd = new SqlCommand("SELECT Talukcode, TalukName FROM MstTaluk ", con);
        //        con.Open();
        //        ddltalukname.DataSource = cmd.ExecuteReader();
        //        ddltalukname.DataTextField = "TalukName";
        //        ddltalukname.DataValueField = "Talukcode";
        //        ddltalukname.DataBind();
        //        con.Close();
        //    }
        //}
        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            try
            {
                string dob = Convert.ToDateTime(txtdob.Text.Trim()).ToString("yyyy-MM-dd");
                string Registrationdate = Convert.ToDateTime(txtregdate.Text.Trim()).ToString("yyyy-MM-dd");
                string gender = string.Empty;
                if (RadioMale.Checked)
                {
                    gender = "M";
                }
                else
                {
                    gender = "F";
                }
                //SqlConnection con = new SqlConnection("Data Source=localhost;Initial Catalog=coursemanager;Integrated Security=True");
                //con.Open();
                //SqlCommand comm = new SqlCommand("Insert into studentmaster(Name,DOB,Gender,Mobile,Registrationdate,Address,Email,Districtcode,Talukcode,Username)" +
                //    "values('" + txtname.Text.Trim() + "','" + dob + "','" + gender + "','" + txtmobile.Text.Trim() + "','"+ Registrationdate + "','" + txtaddress.Text.Trim() + "','" + txtemail.Text.Trim() + "','" + ddldistrictname.SelectedValue + "','" + ddltalukname.SelectedValue + "','"+ txtusername.Text.Trim()+"')", con);
                //comm.ExecuteNonQuery();
                //SqlCommand com = new SqlCommand("Insert into Userlogin(Username,Password)values('" + txtusername.Text.Trim() + "','"+ txtpassword.Text.Trim()+"')", con);
                //com.ExecuteNonQuery();
                //con.Close();


                using (SqlConnection newcon = new SqlConnection(sqlconn))
                {
                    using (SqlCommand cmd = new SqlCommand("spreg", newcon))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;

                        cmd.Parameters.Add("@Name", SqlDbType.VarChar).Value = txtname.Text.Trim();
                        cmd.Parameters.Add("@DOB", SqlDbType.DateTime).Value = dob;
                        cmd.Parameters.Add("@Gender", SqlDbType.Char).Value = gender;
                        cmd.Parameters.Add("@Mobile", SqlDbType.VarChar).Value = txtmobile.Text.Trim();
                        cmd.Parameters.Add("@Registrationdate", SqlDbType.DateTime).Value = Registrationdate;
                        cmd.Parameters.Add("@Address", SqlDbType.VarChar).Value = txtaddress.Text.Trim();
                        cmd.Parameters.Add("@Email", SqlDbType.VarChar).Value = txtemail.Text.Trim();
                        cmd.Parameters.Add("@Districtcode", SqlDbType.Int).Value = ddldistrictname.Text.Trim();
                        cmd.Parameters.Add("@Talukcode", SqlDbType.Int).Value = ddltalukname.Text.Trim();
                        cmd.Parameters.Add("@Username", SqlDbType.VarChar).Value = txtusername.Text.Trim();
                        newcon.Open();
                        cmd.ExecuteNonQuery();
                    }
                }


                LoadData();
                ClearForm();
            }
            catch (Exception ex)
            {
                string msg = ex.Message;
            }
        }

        private void ClearForm()
        {
            txtname.Text = string.Empty;
            txtdob.Text = string.Empty;
            txtmobile.Text = string.Empty;
            txtemail.Text = string.Empty;
            txtaddress.Text = string.Empty;
            ddldistrictname.SelectedIndex = 0;
            ddltalukname.SelectedIndex = 0;
            RadioMale.Checked = false;
            RadioFemale.Checked = false;
        }
        protected void btnback_Click(object sender, EventArgs e)
        {
            ClearForm();
            Response.Redirect("~/Loginform1");
        }

        protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
        {
            if (Calendardob.Visible)
            {
                Calendardob.Visible = false;

            }
            else
            {
                Calendardob.Visible = true;
            }
        }

        protected void Calendardob_SelectionChanged(object sender, EventArgs e)
        {
            txtdob.Text = Calendardob.SelectedDate.ToString("d");
        }

        protected void ddldistrictname_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddldistrictname.SelectedIndex == 0)
            {
                ddltalukname.SelectedIndex = 0;
                ddltalukname.Enabled = false;
            }
            else
            {
                ddltalukname.Enabled = true;
                SqlParameter parameter = new SqlParameter("@Districtcode", ddldistrictname.SelectedValue);
                DataSet ds = Getdata("spgetmsttalukbymstdistrict", parameter);
                ddltalukname.DataSource = ds;
                ddltalukname.DataBind();
                ListItem litaluk = new ListItem("Select Taluk", "-1");
                ddltalukname.Items.Insert(0, litaluk);
            }
        }
    }
}