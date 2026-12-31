<%@ Page Title="Travel Tips" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="tips.aspx.cs" Inherits="tips" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2 class="img">
        <asp:Image ID="Image1" runat="server" ImageUrl="~/imgs/tips.jpg" />
    </h2>
    <h2>Student Travel Tips</h2>
    <p>Keep these guidelines in mind to make your trips safer, cheaper, and more enjoyable:</p>

    <ul class="styled-list">
        <li><strong>Always Carry Your AASTMT Student ID:</strong> Required for accessing student discounts at historical venues and train bookings.</li>
        <li><strong>Pack Lightweight:</strong> Bring flexible clothing suitable for desert walks or beach activities depending on the destination.</li>
        <li><strong>Keep Digital Copies:</strong> Keep copies of your official IDs and reservation receipts on your phone.</li>
        <li><strong>Group Coordination:</strong> Stay connected with trip organizers through official university communication channels.</li>
        <li><strong>Emergency Contacts:</strong> Save the contact details of the trip supervisor prior to departure.</li>
    </ul>
</asp:Content>