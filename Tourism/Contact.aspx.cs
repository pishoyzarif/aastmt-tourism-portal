using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tourism
{
    public partial class Contact : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string studentName = txtName.Text.Trim();
            string regNum = txtRegNum.Text.Trim();
            string tripName = txtTrip.Text.Trim();
            string preferredDate = txtPreferredDate.Text.Trim();

            if (string.IsNullOrEmpty(studentName) || string.IsNullOrEmpty(regNum) || string.IsNullOrEmpty(tripName))
            {
                ShowStatus("Please enter Student Full Name, Registration Number, and Trip Name.", true);
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["TourismDBConnectionString"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(
                "INSERT INTO dbo.TripRegistrations (StudentName, StudentRegNumber, TripName, PreferredDate) VALUES (@StudentName, @StudentRegNumber, @TripName, @PreferredDate)",
                conn))
            {
                cmd.Parameters.AddWithValue("@StudentName", studentName);
                cmd.Parameters.AddWithValue("@StudentRegNumber", regNum);
                cmd.Parameters.AddWithValue("@TripName", tripName);
                cmd.Parameters.AddWithValue("@PreferredDate", string.IsNullOrEmpty(preferredDate) ? (object)DBNull.Value : preferredDate);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            gvRegistrations.DataBind();
            ShowStatus($"Your registration for the trip ({tripName}) has been saved to the database. Thank you, {studentName} (ID: {regNum}).", false);

            txtName.Text = string.Empty;
            txtRegNum.Text = string.Empty;
            txtTrip.Text = string.Empty;
            txtPreferredDate.Text = string.Empty;
        }

        protected void gvRegistrations_RowUpdated(object sender, GridViewUpdatedEventArgs e)
        {
            if (e.Exception == null)
            {
                ShowStatus("Registration updated successfully.", false);
            }
            else
            {
                ShowStatus("Could not update registration: " + e.Exception.Message, true);
                e.ExceptionHandled = true;
            }
        }

        protected void gvRegistrations_RowDeleted(object sender, GridViewDeletedEventArgs e)
        {
            if (e.Exception == null)
            {
                ShowStatus("Registration deleted from the database.", false);
            }
            else
            {
                ShowStatus("Could not delete registration: " + e.Exception.Message, true);
                e.ExceptionHandled = true;
            }
        }

        private void ShowStatus(string message, bool isError)
        {
            lblMessage.Text = message;
            pnlMessage.Visible = true;
            pnlMessage.CssClass = isError ? "alert-message alert-error" : "alert-message";
        }
    }
}
