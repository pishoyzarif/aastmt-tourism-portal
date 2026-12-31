<%@ Page Title="Hotels" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true"
    CodeFile="hotels.aspx.cs" Inherits="hotels" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <h2>Accommodation &amp; Hotel Options</h2>
        <p>We partner with selected hotels and youth hostels to provide safe and budget-friendly stay options for
            students.</p>

        <ul class="styled-list">
            <li><strong>Youth Hostels:</strong> Clean, basic shared rooms suitable for large student groups.</li>
            <li><strong>3-Star Budget Hotels:</strong> Convenient locations with breakfast options included.</li>
            <li><strong>Eco-Lodge Camps:</strong> Beachfront and desert camps for outdoor trips in Dahab and Siwa.</li>
        </ul>

        <div class="card-grid">
            <div class="card">
                <h3 class="img">
                    <asp:Image ID="Image1" runat="server" Height="280px" ImageUrl="~/imgs/Red Sea Beach Resort.jpg"
                        Width="100%" />
                </h3>
                <h3>Red Sea Beach Resort</h3>
                <p>Location: Hurghada | Standard double rooms with student group discount available.</p>
            </div>
            <div class="card">
                <h3 class="img">
                    <asp:Image ID="Image3" runat="server" Height="280px" ImageUrl="~/imgs/nile.jpg" Width="100%" />
                </h3>
                <h3>Nile View Inn</h3>
                <p>Location: Aswan | Central location close to public transportation and historical sites.</p>
            </div>
        </div>

        <div class="data-section">
            <h2>Partner Hotels &amp; Hostels</h2>
            <p>View, sort, edit, or remove student-friendly accommodations stored in the portal database.</p>

            <asp:SqlDataSource ID="sdsHotels" runat="server"
                ConnectionString="<%$ ConnectionStrings:TourismDBConnectionString %>"
                SelectCommand="SELECT HotelId, HotelName, City, AccommodationType, PricePerNightEGP, StudentDiscountPct, Rating, Description FROM dbo.Hotels ORDER BY HotelId DESC"
                InsertCommand="INSERT INTO dbo.Hotels (HotelName, City, AccommodationType, PricePerNightEGP, StudentDiscountPct, Rating, Description) VALUES (@HotelName, @City, @AccommodationType, @PricePerNightEGP, @StudentDiscountPct, @Rating, @Description)"
                UpdateCommand="UPDATE dbo.Hotels SET HotelName = @HotelName, City = @City, AccommodationType = @AccommodationType, PricePerNightEGP = @PricePerNightEGP, StudentDiscountPct = @StudentDiscountPct, Rating = @Rating, Description = @Description WHERE HotelId = @HotelId"
                DeleteCommand="DELETE FROM dbo.Hotels WHERE HotelId = @HotelId">
                <InsertParameters>
                    <asp:Parameter Name="HotelName" Type="String" />
                    <asp:Parameter Name="City" Type="String" />
                    <asp:Parameter Name="AccommodationType" Type="String" />
                    <asp:Parameter Name="PricePerNightEGP" Type="Decimal" />
                    <asp:Parameter Name="StudentDiscountPct" Type="Int32" />
                    <asp:Parameter Name="Rating" Type="Decimal" />
                    <asp:Parameter Name="Description" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="HotelName" Type="String" />
                    <asp:Parameter Name="City" Type="String" />
                    <asp:Parameter Name="AccommodationType" Type="String" />
                    <asp:Parameter Name="PricePerNightEGP" Type="Decimal" />
                    <asp:Parameter Name="StudentDiscountPct" Type="Int32" />
                    <asp:Parameter Name="Rating" Type="Decimal" />
                    <asp:Parameter Name="Description" Type="String" />
                    <asp:Parameter Name="HotelId" Type="Int32" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="HotelId" Type="Int32" />
                </DeleteParameters>
            </asp:SqlDataSource>

            <div class="table-responsive">
                <asp:GridView ID="gvHotels" runat="server" DataSourceID="sdsHotels" DataKeyNames="HotelId"
                    AutoGenerateColumns="False" AllowPaging="True" PageSize="5" AllowSorting="True" CssClass="data-grid"
                    EmptyDataText="No hotels found in the database." OnRowUpdated="gvHotels_RowUpdated"
                    OnRowDeleted="gvHotels_RowDeleted">
                    <HeaderStyle CssClass="grid-header" />
                    <RowStyle CssClass="grid-row" />
                    <AlternatingRowStyle CssClass="grid-alt-row" />
                    <PagerStyle CssClass="grid-pager" />
                    <Columns>
                        <asp:BoundField DataField="HotelId" HeaderText="ID" ReadOnly="True" SortExpression="HotelId" />
                        <asp:BoundField DataField="HotelName" HeaderText="Hotel Name" SortExpression="HotelName" />
                        <asp:BoundField DataField="City" HeaderText="City" SortExpression="City" />
                        <asp:BoundField DataField="AccommodationType" HeaderText="Type"
                            SortExpression="AccommodationType" />
                        <asp:BoundField DataField="PricePerNightEGP" HeaderText="Price / Night (EGP)"
                            SortExpression="PricePerNightEGP" DataFormatString="{0:0.00}" />
                        <asp:BoundField DataField="StudentDiscountPct" HeaderText="Discount (%)"
                            SortExpression="StudentDiscountPct" />
                        <asp:BoundField DataField="Rating" HeaderText="Rating" SortExpression="Rating"
                            DataFormatString="{0:0.0}" />
                        <asp:BoundField DataField="Description" HeaderText="Description" />
                        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" ButtonType="Button"
                            ControlStyle-CssClass="grid-btn" HeaderText="Actions" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>

        <div class="data-section">
            <h2>Add New Hotel Option</h2>
            <p>Register a new partner hotel, hostel, or eco-camp in the database.</p>

            <asp:DetailsView ID="dvHotelEntry" runat="server" DataSourceID="sdsHotels" DataKeyNames="HotelId"
                AutoGenerateRows="False" DefaultMode="Insert" CssClass="details-view" HeaderText="New Hotel Entry"
                OnItemInserting="dvHotelEntry_ItemInserting" OnItemInserted="dvHotelEntry_ItemInserted">
                <HeaderStyle CssClass="details-header" />
                <FieldHeaderStyle CssClass="details-label" />
                <RowStyle CssClass="details-row" />
                <CommandRowStyle CssClass="details-command" />
                <Fields>
                    <asp:BoundField DataField="HotelName" HeaderText="Hotel Name:" />
                    <asp:BoundField DataField="City" HeaderText="City:" />
                    <asp:BoundField DataField="AccommodationType" HeaderText="Accommodation Type:" />
                    <asp:BoundField DataField="PricePerNightEGP" HeaderText="Price / Night (EGP):" />
                    <asp:BoundField DataField="StudentDiscountPct" HeaderText="Student Discount (%):" />
                    <asp:BoundField DataField="Rating" HeaderText="Rating (1.0 - 5.0):" />
                    <asp:BoundField DataField="Description" HeaderText="Description:" />
                    <asp:CommandField ShowInsertButton="True" InsertText="Add Hotel" CancelText="Clear"
                        ButtonType="Button" ControlStyle-CssClass="btn-submit" />
                </Fields>
            </asp:DetailsView>

            <asp:Panel ID="pnlHotelStatus" runat="server" Visible="false" CssClass="alert-message">
                <asp:Label ID="lblHotelStatus" runat="server"></asp:Label>
            </asp:Panel>
        </div>
    </asp:Content>