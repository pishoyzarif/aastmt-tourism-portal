<%@ Page Title="Home" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 599px;
            height: 201px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="banner-wrap">
        <img alt="AASTMT Tourism Banner" src="imgs/aast-banner.jpg" class="page-banner" />
    </div>
    <h2>Welcome to AASTMT Student Travel Portal</h2>
    <p>This portal is dedicated to helping AASTMT students discover popular travel destinations in Egypt, find budget-friendly accommodation options, and participate in organized university trips throughout the academic year.</p>
    
    <div class="card-grid">
        <div class="card">
            <h3>Explore Destinations</h3>
            <p>Discover historic cities, coastal beaches, and desert adventures tailored for student schedules.</p>
        </div>
        <div class="card">
            <h3>Student Discounts</h3>
            <p>Learn how to use your student ID to secure discounts on hotels, museum tickets, and transportation.</p>
        </div>
        <div class="card">
            <h3>Upcoming Trips</h3>
            <p>Check out our scheduled weekend trips and register online to reserve your space easily.</p>
        </div>
    </div>
</asp:Content>