<%@ Page Title="Destinations" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true"
    CodeFile="destinations.aspx.cs" Inherits="destinations" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <h2>Popular Student Destinations</h2>
        <p>Here are some of the most recommended destinations for university group trips and weekend getaways:</p>

        <div class="card-grid">
            <div class="card">
                <h3 class="img">
                    <asp:Image ID="Image1" runat="server" ImageUrl="~/imgs/blue-lagoon.jpg" Height="250px"
                        Width="250px" />
                </h3>
                <h3>Dahab &amp; South Sinai</h3>
                <p>Known for relaxed beach camps, snorkeling, and affordable seafood. Ideal for mid-semester break
                    relaxation.</p>
            </div>
            <div class="card">
                <h3 class="img">
                    <asp:Image ID="Image2" runat="server" Height="250px" ImageUrl="~/imgs/Luxor.jpg" Width="250px" />
                </h3>
                <h3>Luxor &amp; Aswan</h3>
                <p>Rich in ancient history, temples, and Nile cruises. Best visited during the winter term breaks.</p>
            </div>
            <div class="card">
                <h3 class="img">
                    <asp:Image ID="Image3" runat="server" ImageUrl="~/imgs/siwa.jpg" Height="250px" Width="250px" />
                </h3>
                <h3>Siwa Oasis</h3>
                <p>A tranquil desert destination offering salt lakes, eco-lodges, and cultural heritage experiences.</p>
            </div>
            <div class="card">
                <h3 class="img">
                    <asp:Image ID="Image4" runat="server" ImageUrl="~/imgs/alex.jpg" Height="250px" Width="250px" />
                </h3>
                <h3>Alexandria Coast</h3>
                <p>Perfect for quick day trips, featuring historical landmarks like Qaitbay Citadel and the Bibliotheca
                    Alexandrina.</p>
            </div>
        </div>

        <div class="data-section">
            <h2>Destinations Directory</h2>
            <p>Browse, sort, update, or remove destinations stored in the portal database.</p>

            <asp:SqlDataSource ID="sdsDestinations" runat="server"
                ConnectionString="<%$ ConnectionStrings:TourismDBConnectionString %>"
                SelectCommand="SELECT DestinationId, DestinationName, Governorate, Category, BestSeason, StudentPriceEGP, Description FROM dbo.Destinations ORDER BY DestinationId DESC"
                InsertCommand="INSERT INTO dbo.Destinations (DestinationName, Governorate, Category, BestSeason, StudentPriceEGP, Description) VALUES (@DestinationName, @Governorate, @Category, @BestSeason, @StudentPriceEGP, @Description)"
                UpdateCommand="UPDATE dbo.Destinations SET DestinationName = @DestinationName, Governorate = @Governorate, Category = @Category, BestSeason = @BestSeason, StudentPriceEGP = @StudentPriceEGP, Description = @Description WHERE DestinationId = @DestinationId"
                DeleteCommand="DELETE FROM dbo.Destinations WHERE DestinationId = @DestinationId">
                <InsertParameters>
                    <asp:Parameter Name="DestinationName" Type="String" />
                    <asp:Parameter Name="Governorate" Type="String" />
                    <asp:Parameter Name="Category" Type="String" />
                    <asp:Parameter Name="BestSeason" Type="String" />
                    <asp:Parameter Name="StudentPriceEGP" Type="Decimal" />
                    <asp:Parameter Name="Description" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="DestinationName" Type="String" />
                    <asp:Parameter Name="Governorate" Type="String" />
                    <asp:Parameter Name="Category" Type="String" />
                    <asp:Parameter Name="BestSeason" Type="String" />
                    <asp:Parameter Name="StudentPriceEGP" Type="Decimal" />
                    <asp:Parameter Name="Description" Type="String" />
                    <asp:Parameter Name="DestinationId" Type="Int32" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="DestinationId" Type="Int32" />
                </DeleteParameters>
            </asp:SqlDataSource>

            <div class="table-responsive">
                <asp:GridView ID="gvDestinations" runat="server" DataSourceID="sdsDestinations"
                    DataKeyNames="DestinationId" AutoGenerateColumns="False" AllowPaging="True" PageSize="5"
                    AllowSorting="True" CssClass="data-grid" EmptyDataText="No destinations found in the database."
                    OnRowUpdated="gvDestinations_RowUpdated" OnRowDeleted="gvDestinations_RowDeleted">
                    <HeaderStyle CssClass="grid-header" />
                    <RowStyle CssClass="grid-row" />
                    <AlternatingRowStyle CssClass="grid-alt-row" />
                    <PagerStyle CssClass="grid-pager" />
                    <Columns>
                        <asp:BoundField DataField="DestinationId" HeaderText="ID" ReadOnly="True"
                            SortExpression="DestinationId" />
                        <asp:BoundField DataField="DestinationName" HeaderText="Destination"
                            SortExpression="DestinationName" />
                        <asp:BoundField DataField="Governorate" HeaderText="Governorate" SortExpression="Governorate" />
                        <asp:BoundField DataField="Category" HeaderText="Category" SortExpression="Category" />
                        <asp:BoundField DataField="BestSeason" HeaderText="Best Season" SortExpression="BestSeason" />
                        <asp:BoundField DataField="StudentPriceEGP" HeaderText="Student Price (EGP)"
                            SortExpression="StudentPriceEGP" DataFormatString="{0:0.00}" />
                        <asp:BoundField DataField="Description" HeaderText="Description" />
                        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" ButtonType="Button"
                            ControlStyle-CssClass="grid-btn" HeaderText="Actions" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>

        <div class="data-section">
            <h2>Add New Destination</h2>
            <p>Use the form below to insert a new student trip destination into the database.</p>

            <asp:DetailsView ID="dvDestinationEntry" runat="server" DataSourceID="sdsDestinations"
                DataKeyNames="DestinationId" AutoGenerateRows="False" DefaultMode="Insert" CssClass="details-view"
                HeaderText="New Destination Entry" OnItemInserting="dvDestinationEntry_ItemInserting"
                OnItemInserted="dvDestinationEntry_ItemInserted">
                <HeaderStyle CssClass="details-header" />
                <FieldHeaderStyle CssClass="details-label" />
                <RowStyle CssClass="details-row" />
                <CommandRowStyle CssClass="details-command" />
                <Fields>
                    <asp:BoundField DataField="DestinationName" HeaderText="Destination Name:" />
                    <asp:BoundField DataField="Governorate" HeaderText="Governorate:" />
                    <asp:BoundField DataField="Category" HeaderText="Category:" />
                    <asp:BoundField DataField="BestSeason" HeaderText="Best Season:" />
                    <asp:BoundField DataField="StudentPriceEGP" HeaderText="Student Price (EGP):" />
                    <asp:BoundField DataField="Description" HeaderText="Description:" />
                    <asp:CommandField ShowInsertButton="True" InsertText="Add Destination" CancelText="Clear"
                        ButtonType="Button" ControlStyle-CssClass="btn-submit" />
                </Fields>
            </asp:DetailsView>

            <asp:Panel ID="pnlDestStatus" runat="server" Visible="false" CssClass="alert-message">
                <asp:Label ID="lblDestStatus" runat="server"></asp:Label>
            </asp:Panel>
        </div>
    </asp:Content>