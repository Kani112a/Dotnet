using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Student_Registration
{
    public partial class Gridviewcourseregistered : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Loaddata();
            }
        }

        public void Loaddata()
        {
            try
            {
                using (SqlConnection con = new SqlConnection("Data Source=localhost;Initial Catalog=coursemanager;Integrated Security=True"))
                {
                    SqlCommand comm = new SqlCommand("Select * from courseregistration", con);
                    SqlDataAdapter d = new SqlDataAdapter(comm);
                    DataTable dt = new DataTable();
                    d.Fill(dt);
                    grdcourseregistered.DataSource = dt;
                    grdcourseregistered.DataBind();
                }
            }
            catch (Exception ex)
            {
                string msg = ex.Message;
            }
        }

        protected void grdcourseregistered_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {

            //String ID = Convert.ToString(grdcourseregistered.DataKeys[e.RowIndex].Values["RegistrationID"].ToString());
            int ID = Convert.ToInt32(grdcourseregistered.DataKeys[e.RowIndex].Values["ID"].ToString());
            SqlConnection con = new SqlConnection("Data Source=localhost;Initial Catalog=coursemanager;Integrated Security=True;");
            con.Open();
            SqlCommand comm = new SqlCommand("delete from courseregistration where ID=" + ID + "", con);
           int deletecount = comm.ExecuteNonQuery();
            con.Close();
            Loaddata();
        }
    }
}