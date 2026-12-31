using System;
using System.Web.UI.WebControls;

public partial class hotels : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void dvHotelEntry_ItemInserting(object sender, DetailsViewInsertEventArgs e)
    {
        string[] requiredFields = { "HotelName", "City", "AccommodationType", "PricePerNightEGP", "StudentDiscountPct", "Rating", "Description" };
        foreach (string field in requiredFields)
        {
            object val = e.Values[field];
            if (val == null || string.IsNullOrWhiteSpace(val.ToString()))
            {
                ShowStatus("Please fill in all hotel fields before inserting.", true);
                e.Cancel = true;
                return;
            }
        }

        decimal price;
        if (!decimal.TryParse(e.Values["PricePerNightEGP"].ToString(), out price) || price < 0)
        {
            ShowStatus("Please enter a valid positive number for Price / Night (EGP).", true);
            e.Cancel = true;
            return;
        }

        int discount;
        if (!int.TryParse(e.Values["StudentDiscountPct"].ToString(), out discount) || discount < 0 || discount > 100)
        {
            ShowStatus("Student Discount (%) must be a whole number between 0 and 100.", true);
            e.Cancel = true;
            return;
        }

        decimal rating;
        if (!decimal.TryParse(e.Values["Rating"].ToString(), out rating) || rating < 1 || rating > 5)
        {
            ShowStatus("Rating must be between 1.0 and 5.0.", true);
            e.Cancel = true;
            return;
        }
    }

    protected void dvHotelEntry_ItemInserted(object sender, DetailsViewInsertedEventArgs e)
    {
        if (e.Exception == null)
        {
            gvHotels.DataBind();
            dvHotelEntry.ChangeMode(DetailsViewMode.Insert);
            ShowStatus("New hotel added to the database successfully!", false);
        }
        else
        {
            ShowStatus("Database error: " + e.Exception.Message, true);
            e.ExceptionHandled = true;
        }
    }

    protected void gvHotels_RowUpdated(object sender, GridViewUpdatedEventArgs e)
    {
        if (e.Exception == null)
        {
            ShowStatus("Hotel details updated successfully.", false);
        }
        else
        {
            ShowStatus("Could not update hotel: " + e.Exception.Message, true);
            e.ExceptionHandled = true;
        }
    }

    protected void gvHotels_RowDeleted(object sender, GridViewDeletedEventArgs e)
    {
        if (e.Exception == null)
        {
            ShowStatus("Hotel removed from the database.", false);
        }
        else
        {
            ShowStatus("Could not delete hotel: " + e.Exception.Message, true);
            e.ExceptionHandled = true;
        }
    }

    private void ShowStatus(string message, bool isError)
    {
        lblHotelStatus.Text = message;
        pnlHotelStatus.Visible = true;
        pnlHotelStatus.CssClass = isError ? "alert-message alert-error" : "alert-message";
    }
}
