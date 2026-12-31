# AASTMT Tourism & Travel Portal

An ASP.NET Web Forms and SQL Server web application designed to help university students discover travel destinations in Egypt, browse budget-friendly accommodation options, review student travel tips, and register for organized university trips.

---

## Project Overview

**AASTMT Tourism & Travel Portal** is a university web development project built with ASP.NET Web Forms (`.NET Framework 4.7.2` / `4.8`) and Microsoft SQL Server. It provides a centralized student travel portal featuring informational pages alongside full database-driven CRUD (Create, Read, Update, Delete) management for destinations, partner hotels, and student trip registrations.

---

## Main Features

- **Home Portal (`Default.aspx`)**: Overview of the AASTMT Student Travel Portal highlighting destination discovery, student ID discounts, and upcoming trip registration.
- **Destinations Directory (`destinations.aspx`)**:
  - Featured student destinations (Dahab & South Sinai, Luxor & Aswan, Siwa Oasis, Alexandria Coast).
  - Interactive `GridView` with sorting, paging, inline editing, and deletion backed by SQL Server (`dbo.Destinations`).
  - `DetailsView` form with server-side validation to insert new destinations.
- **Partner Hotels & Hostels (`hotels.aspx`)**:
  - Overview of student-friendly accommodation tiers (Youth Hostels, 3-Star Budget Hotels, Eco-Lodge Camps).
  - Interactive `GridView` with sorting, paging, inline editing, and deletion backed by SQL Server (`dbo.Hotels`).
  - `DetailsView` form with validation for price, discount percentage (`0–100%`), and rating (`1.0–5.0`).
- **Student Travel Tips (`tips.aspx`)**: Practical guidelines on carrying student IDs for discounts, packing, digital document backups, and group coordination.
- **Trip Registration (`Contact.aspx`)**:
  - Student trip registration form (Full Name, Registration Number, Trip Name, Preferred Date) using parameterized `SqlCommand` queries to prevent SQL injection.
  - Live `GridView` displaying registered student trips (`dbo.TripRegistrations`) with inline edit and delete support.
- **Unified Layout (`MasterPage.master`)**: Consistent header navigation, responsive styling (`StyleSheet.css`), and footer across all pages.

---

## Technologies & Tools Used

- **Backend**: C#, ASP.NET Web Forms (`.NET Framework 4.7.2` / `4.8`), ADO.NET (`System.Data.SqlClient`)
- **Frontend**: HTML5, CSS3 (`StyleSheet.css`), ASP.NET Server Controls (`GridView`, `DetailsView`, `SqlDataSource`)
- **Database**: Microsoft SQL Server (`.\SQLEXPRESS`, `TourismDB`)
- **Compiler / Tooling**: `Microsoft.CodeDom.Providers.DotNetCompilerPlatform` (`v2.0.1`), NuGet
- **IDE**: Microsoft Visual Studio (`Tourism.slnx`) & SQL Server Management Studio (SSMS)

---

## Project Structure

```text
├── Tourism.slnx                 # Visual Studio solution file
├── TourismDB.sql                # SQL Server schema & seed data script
├── .gitignore                   # Git ignore rules for VS, .NET, SQL, & secrets
├── README.md                    # Project documentation
└── Tourism/                     # ASP.NET Web Forms website project
    ├── MasterPage.master(.cs)   # Shared site layout & navigation
    ├── Default.aspx(.cs)        # Home page
    ├── destinations.aspx(.cs)   # Destinations showcase & CRUD directory
    ├── hotels.aspx(.cs)         # Hotels showcase & CRUD directory
    ├── tips.aspx(.cs)           # Student travel tips
    ├── Contact.aspx(.cs)        # Trip registration form & CRUD table
    ├── StyleSheet.css           # Application styles
    ├── Web.config               # App configuration & SQL connection string
    ├── packages.config          # NuGet package references
    └── imgs/                    # Image assets for pages and cards
```

---

## Installation Instructions

### Prerequisites

- **Windows** with **Visual Studio** (2019 / 2022 or newer with ASP.NET and web development workload)
- **.NET Framework 4.7.2** (or **4.8**) Developer Pack
- **Microsoft SQL Server Express** (`.\SQLEXPRESS`) and **SQL Server Management Studio (SSMS)**

### Setup Steps

1. **Clone the repository**
   ```bash
   git clone https://github.com/pishoyzarif/aastmt-tourism-portal.git
   cd aastmt-tourism-portal
   ```

2. **Initialize the SQL Server database**
   - Open **SQL Server Management Studio (SSMS)** and connect to `.\SQLEXPRESS` using Windows Authentication.
   - Open `TourismDB.sql` from the repository root and execute the script.
   - This creates the `TourismDB` database, tables (`dbo.Destinations`, `dbo.Hotels`, `dbo.TripRegistrations`), and sample seed data.

3. **Verify the connection string (if needed)**
   - Open `Tourism/Web.config` and confirm `TourismDBConnectionString` matches your local SQL Server instance (default is `.\SQLEXPRESS` with `Integrated Security=True`):
     ```xml
     <add name="TourismDBConnectionString"
          connectionString="Data Source=.\SQLEXPRESS;Initial Catalog=TourismDB;Integrated Security=True;TrustServerCertificate=True"
          providerName="System.Data.SqlClient" />
     ```

4. **Restore NuGet packages**
   - Open `Tourism.slnx` in Visual Studio.
   - Visual Studio will automatically restore `Microsoft.CodeDom.Providers.DotNetCompilerPlatform` from `Tourism/packages.config` on build (or right-click the solution and select **Restore NuGet Packages**).

---

## How to Run the Project Locally

1. Open `Tourism.slnx` in **Visual Studio**.
2. Set `Tourism/Default.aspx` as the start page (if not already set).
3. Press **F5** (Run with Debugging) or **Ctrl + F5** (Start Without Debugging) to launch the site on IIS Express (`http://localhost:59473/`).
4. Use the navigation bar to explore **Home**, **Destinations**, **Hotels**, **Travel Tips**, and **Trip Registration**.

---

## Screenshots

> Screenshots of the running application (Home, Destinations Directory, Partner Hotels, and Trip Registration) can be added here after running locally in IIS Express.

---

## University Project Information

- **Project Name**: AASTMT Tourism & Travel Portal (`aastmt-tourism-portal`)
- **Institution**: Arab Academy for Science, Technology & Maritime Transport (AASTMT)
- **Developed By**: Pishoy Zarif
- **Academic Year**: 2026
