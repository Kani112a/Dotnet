using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Student_Registration
{
    public partial class Loginredirect : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Name"]!=null)
            { 
            lblname.Text = Session["Name"].ToString();
            }
            if (Session["RegistrationID"]!=null)
            { 
            lblRegisterID.Text = Session["RegistrationID"].ToString();
            }
        }

    }
}