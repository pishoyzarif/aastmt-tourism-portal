<%@ Page Title="Trip Registration" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true"
    CodeFile="Contact.aspx.cs" Inherits="Tourism.Contact" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <h2>
            <asp:Image ID="Image1" runat="server" Height="102px" ImageUrl="~/imgs/reg-your-travel.jpg"
                style="text-align: center" Width="254px" />
        </h2>
        <h2>Register for a Trip</h2>
        <p>Please fill out the form below to register your attendance for upcoming university trips.</p>

        <div class="form-group">
            <label for="txtName">Student Full Name:</label>
            <asp:TextBox ID="txtName" runat="server" placeholder="e.g., Pishoy Zarif"></asp:TextBox>
        </div>

        <div class="form-group">
            <label for="txtRegNum">Registration Number:</label>
            <asp:TextBox ID="txtRegNum" runat="server" placeholder="e.g., 261002933"></asp:TextBox>
        </div>

        <div class="form-group">
            <label for="txtTrip">Trip Name:</label>
            <asp:TextBox ID="txtTrip" runat="server" placeholder="e.g., Dahab Blue Lagoon"></asp:TextBox>
        </div>

        <div class="form-group">
            <label for="txtPreferredDate">Preferred Date:</label>
            <asp:TextBox ID="txtPreferredDate" runat="server" placeholder="e.g., 2026-12-20"></asp:TextBox>
        </div>

        <asp:Button ID="btnSubmit" runat="server" Text="Submit Registration" CssClass="btn-submit"
            OnClick="btnSubmit_Click" />

        <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert-message">
            <asp:Label ID="lblMessage" runat="server"></asp:Label>
        </asp:Panel>

        <div class="data-section">
            <h2>Registered Student Trips</h2>
            <p>View, update, or cancel student trip registrations saved in the database.</p>

            <asp:SqlDataSource ID="sdsRegistrations" runat="server"
                ConnectionString="<%$ ConnectionStrings:TourismDBConnectionString %>"
                SelectCommand="SELECT RegistrationId, StudentName, StudentRegNumber, TripName, PreferredDate, RegisteredAt FROM dbo.TripRegistrations ORDER BY RegistrationId DESC"
                InsertCommand="INSERT INTO dbo.TripRegistrations (StudentName, StudentRegNumber, TripName, PreferredDate) VALUES (@StudentName, @StudentRegNumber, @TripName, @PreferredDate)"
                UpdateCommand="UPDATE dbo.TripRegistrations SET StudentName = @StudentName, StudentRegNumber = @StudentRegNumber, TripName = @TripName, PreferredDate = @PreferredDate WHERE RegistrationId = @RegistrationId"
                DeleteCommand="DELETE FROM dbo.TripRegistrations WHERE RegistrationId = @RegistrationId">
                <InsertParameters>
                    <asp:Parameter Name="StudentName" Type="String" />
                    <asp:Parameter Name="StudentRegNumber" Type="String" />
                    <asp:Parameter Name="TripName" Type="String" />
                    <asp:Parameter Name="PreferredDate" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="StudentName" Type="String" />
                    <asp:Parameter Name="StudentRegNumber" Type="String" />
                    <asp:Parameter Name="TripName" Type="String" />
                    <asp:Parameter Name="PreferredDate" Type="String" />
                    <asp:Parameter Name="RegistrationId" Type="Int32" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="RegistrationId" Type="Int32" />
                </DeleteParameters>
            </asp:SqlDataSource>

            <div class="table-responsive">
                <asp:GridView ID="gvRegistrations" runat="server" DataSourceID="sdsRegistrations"
                    DataKeyNames="RegistrationId" AutoGenerateColumns="False" AllowPaging="True" PageSize="5"
                    AllowSorting="True" CssClass="data-grid" EmptyDataText="No student trip registrations found."
                    OnRowUpdated="gvRegistrations_RowUpdated" OnRowDeleted="gvRegistrations_RowDeleted">
                    <HeaderStyle CssClass="grid-header" />
                    <RowStyle CssClass="grid-row" />
                    <AlternatingRowStyle CssClass="grid-alt-row" />
                    <PagerStyle CssClass="grid-pager" />
                    <Columns>
                        <asp:BoundField DataField="RegistrationId" HeaderText="ID" ReadOnly="True"
                            SortExpression="RegistrationId" />
                        <asp:BoundField DataField="StudentName" HeaderText="Student Name"
                            SortExpression="StudentName" />
                        <asp:BoundField DataField="StudentRegNumber" HeaderText="Reg. Number"
                            SortExpression="StudentRegNumber" />
                        <asp:BoundField DataField="TripName" HeaderText="Trip Name" SortExpression="TripName" />
                        <asp:BoundField DataField="PreferredDate" HeaderText="Preferred Date"
                            SortExpression="PreferredDate" />
                        <asp:BoundField DataField="RegisteredAt" HeaderText="Registered At" ReadOnly="True"
                            SortExpression="RegisteredAt" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
                        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" ButtonType="Button"
                            ControlStyle-CssClass="grid-btn" HeaderText="Actions" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </asp:Content>