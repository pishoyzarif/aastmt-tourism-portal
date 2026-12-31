using System;
using System.Web.UI.WebControls;

public partial class destinations : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void dvDestinationEntry_ItemInserting(object sender, DetailsViewInsertEventArgs e)
    {
        string[] requiredFields = { "DestinationName", "Governorate", "Category", "BestSeason", "StudentPriceEGP", "Description" };
        foreach (string field in requiredFields)
        {
            object val = e.Values[field];
            if (val == null || string.IsNullOrWhiteSpace(val.ToString()))
            {
                ShowStatus("Please fill in all destination fields before inserting.", true);
                e.Cancel = true;
                return;
            }
        }

        decimal price;
        if (!decimal.TryParse(e.Values["StudentPriceEGP"].ToString(), out price) || price < 0)
        {
            ShowStatus("Please enter a valid positive number for Student Price (EGP).", true);
            e.Cancel = true;
            return;
        }
    }

    protected void dvDestinationEntry_ItemInserted(object sender, DetailsViewInsertedEventArgs e)
    {
        if (e.Exception == null)
        {
            gvDestinations.DataBind();
            dvDestinationEntry.ChangeMode(DetailsViewMode.Insert);
            ShowStatus("New destination added to the database successfully!", false);
        }
        else
        {
            ShowStatus("Database error: " + e.Exception.Message, true);
            e.ExceptionHandled = true;
        }
    }

    protected void gvDestinations_RowUpdated(object sender, GridViewUpdatedEventArgs e)
    {
        if (e.Exception == null)
        {
            ShowStatus("Destination updated successfully.", false);
        }
        else
        {
            ShowStatus("Could not update destination: " + e.Exception.Message, true);
            e.ExceptionHandled = true;
        }
    }

    protected void gvDestinations_RowDeleted(object sender, GridViewDeletedEventArgs e)
    {
        if (e.Exception == null)
        {
            ShowStatus("Destination removed from the database.", false);
        }
        else
        {
            ShowStatus("Could not delete destination: " + e.Exception.Message, true);
            e.ExceptionHandled = true;
        }
    }

    private void ShowStatus(string message, bool isError)
    {
        lblDestStatus.Text = message;
        pnlDestStatus.Visible = true;
        pnlDestStatus.CssClass = isError ? "alert-message alert-error" : "alert-message";
    }
}
