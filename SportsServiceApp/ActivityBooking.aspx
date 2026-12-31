<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ActivityBooking.aspx.cs" Inherits="SportsServiceApp.ActivityBooking" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Activity Booking Management - Seri Harmoni</title>
    <link href="StyleSheetActivityBooking.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server" defaultbutton="btnSave">
        <!-- Top Navbar -->
        <header class="navbar">
            <a class="brand" href="Default.aspx">
                <span class="brand-main">SERI HARMONI</span>
                <span class="brand-divider">|</span>
                <span class="brand-sub">Sports Services</span>
            </a>
            <div class="nav-right">
                <span class="staff-label">STAFF:
                    <asp:Label ID="lblStaffName" runat="server" Text="GUEST"></asp:Label></span>
                <asp:Button ID="btnLogout" runat="server" Text="LOGOUT" CssClass="btn-outline" OnClick="btnLogout_Click" CausesValidation="false" UseSubmitBehavior="false" />
            </div>
        </header>

        <main class="container">
            <!-- Header -->
            <section class="page-header">
                <p class="eyebrow">DEPARTMENT 12 • OPERATIONS</p>
                <h1>Activity Booking Management</h1>
                <p class="subtitle">Register, track, and manage member bookings for sports facility sessions seamlessly.</p>
            </section>

            <!-- Alert Message -->
            <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert-box">
                <asp:Label ID="lblMessage" runat="server"></asp:Label>
            </asp:Panel>

            <!-- KPI Cards -->
            <section class="kpi-grid">
                <div class="kpi-card">
                    <span class="kpi-label">TOTAL BOOKINGS</span>
                    <asp:Label ID="lblTotalBookings" runat="server" Text="0" CssClass="kpi-value"></asp:Label>
                </div>
                <div class="kpi-card">
                    <span class="kpi-label">TOTAL PARTICIPANTS</span>
                    <asp:Label ID="lblTotalParticipants" runat="server" Text="0" CssClass="kpi-value"></asp:Label>
                </div>
                <div class="kpi-card">
                    <span class="kpi-label">CONFIRMED REVENUE</span>
                    <asp:Label ID="lblTotalRevenue" runat="server" Text="RM 0.00" CssClass="kpi-value"></asp:Label>
                </div>
            </section>

            <!-- Add / Edit Form -->
            <section class="card">
                <h2 class="card-title">
                    <asp:Label ID="lblFormTitle" runat="server" Text="Add New Activity Booking"></asp:Label>
                </h2>
                <asp:HiddenField ID="hfBookingID" runat="server" />

                <div class="form-grid">
                    <div class="form-group">
                        <label for="ddlSession">FACILITY SESSION</label>
                        <asp:DropDownList ID="ddlSession" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label for="txtMemberName">MEMBER NAME</label>
                        <asp:TextBox ID="txtMemberName" runat="server" MaxLength="100" CssClass="form-control" placeholder="e.g. Ahmad Faiz"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="txtMemberEmail">MEMBER EMAIL</label>
                        <asp:TextBox ID="txtMemberEmail" runat="server" MaxLength="100" TextMode="Email" CssClass="form-control" placeholder="e.g. faiz@email.com"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="txtPhone">PHONE NUMBER</label>
                        <asp:TextBox ID="txtPhone" runat="server" MaxLength="20" CssClass="form-control" placeholder="e.g. 012-3456789"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="txtBookingDate">BOOKING DATE</label>
                        <asp:TextBox ID="txtBookingDate" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="txtParticipants">PARTICIPANTS</label>
                        <asp:TextBox ID="txtParticipants" runat="server" TextMode="Number" CssClass="form-control" Text="1"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="txtTotalFee">TOTAL FEE (RM)</label>
                        <asp:TextBox ID="txtTotalFee" runat="server" CssClass="form-control" placeholder="e.g. 50.00"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="ddlStatus">BOOKING STATUS</label>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                            <asp:ListItem Text="Confirmed" Value="Confirmed"></asp:ListItem>
                            <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                            <asp:ListItem Text="Cancelled" Value="Cancelled"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="form-actions">
                    <asp:Button ID="btnSave" runat="server" Text="SAVE BOOKING" CssClass="btn-primary" OnClick="btnSave_Click" />
                    <asp:Button ID="btnReset" runat="server" Text="Reset Form" CssClass="btn-secondary" OnClick="btnReset_Click" CausesValidation="false" />
                </div>
            </section>

            <!-- Search & Table Overview -->
            <section class="card">
                <div class="table-header">
                    <h2 class="card-title" style="margin: 0;">Booking Schedule Overview</h2>
                    <asp:Panel ID="pnlFilter" runat="server" CssClass="filter-bar" DefaultButton="btnSearch">
                        <asp:TextBox ID="txtSearch" runat="server" aria-label="Search member or facility" CssClass="form-control search-input" placeholder="Search member or facility..."></asp:TextBox>
                        <asp:DropDownList ID="ddlFilterStatus" runat="server" aria-label="Filter by status" CssClass="form-control filter-select" AutoPostBack="true" OnSelectedIndexChanged="btnSearch_Click">
                            <asp:ListItem Text="All Status" Value=""></asp:ListItem>
                            <asp:ListItem Text="Confirmed" Value="Confirmed"></asp:ListItem>
                            <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                            <asp:ListItem Text="Cancelled" Value="Cancelled"></asp:ListItem>
                        </asp:DropDownList>
                        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn-secondary" OnClick="btnSearch_Click" />
                    </asp:Panel>
                </div>

                <div class="table-responsive">
                    <asp:GridView ID="gvBookings" runat="server" AutoGenerateColumns="False" CssClass="data-table"
                        DataKeyNames="BookingID" OnRowCommand="gvBookings_RowCommand" EmptyDataText="No bookings found.">
                        <Columns>
                            <asp:BoundField DataField="BookingID" HeaderText="ID" />
                            <asp:BoundField DataField="FacilityName" HeaderText="FACILITY" />
                            <asp:BoundField DataField="MemberName" HeaderText="MEMBER" />
                            <asp:BoundField DataField="PhoneNumber" HeaderText="PHONE" />
                            <asp:BoundField DataField="BookingDate" HeaderText="DATE" DataFormatString="{0:dd MMM yyyy}" />
                            <asp:BoundField DataField="ParticipantsCount" HeaderText="PAX" />
                            <asp:BoundField DataField="TotalFee" HeaderText="TOTAL (RM)" DataFormatString="RM {0:N2}" />
                            <asp:TemplateField HeaderText="STATUS">
                                <ItemTemplate>
                                    <span class='<%# "badge badge-" + Eval("BookingStatus").ToString().ToLower() %>'>
                                        <%# Eval("BookingStatus") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="ACTIONS">
                                <ItemTemplate>
                                    <asp:LinkButton ID="lnkEdit" runat="server" CommandName="EditRow" CommandArgument='<%# Eval("BookingID") %>' CssClass="action-link edit-link">Edit</asp:LinkButton>
                                    <asp:LinkButton ID="lnkDelete" runat="server" CommandName="DeleteRow" CommandArgument='<%# Eval("BookingID") %>' CssClass="action-link delete-link" OnClientClick="return confirm('Delete this booking?');">Delete</asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </section>
        </main>
    </form>
</body>
</html>
