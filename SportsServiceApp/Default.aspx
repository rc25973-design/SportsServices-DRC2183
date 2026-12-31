<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="SportsServiceApp._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="text-center mb-5">
        <h1 class="fw-semibold mb-2">Sports Services Management System</h1>
        <p class="text-muted small">For staff of the Sports Services Department, Seri Harmoni Convention and Leisure Centre.</p>
    </div>

    <div class="row g-4">
        <div class="col-lg-4">
            <div class="card h-100">
                <div class="card-header">About this system</div>
                <div class="card-body p-4">
                    <p>This system keeps the daily work of the Sports Services Department in one place.</p>
                    <p>Staff record the centre's sports facilities, plan sessions for each facility, take activity bookings from guests, and assign coaches to those sessions.</p>
                    <p class="mb-0">Choose a module to start. Every page shares the menu at the top, and <strong>Logout</strong> ends your session.</p>
                </div>
            </div>
        </div>

        <div class="col-lg-8">
            <div class="card h-100">
                <div class="card-header">Modules</div>
                <ul class="list-group list-group-flush home-modules">
                    <li class="list-group-item">
                        <div>
                            <h2 class="h5 mb-1">Sports Facilities</h2>
                            <p class="small text-muted mb-0">Courts, halls and pools, with capacity and hourly rate.</p>
                        </div>
                        <span class="home-figure"><asp:Label ID="lblFacilityCount" runat="server" Text="-" /> facilities</span>
                        <a class="btn btn-outline-secondary btn-sm" runat="server" href="~/SportsFacility">Open</a>
                    </li>
                    <li class="list-group-item">
                        <div>
                            <h2 class="h5 mb-1">Facility Sessions</h2>
                            <p class="small text-muted mb-0">Schedule sessions per facility and track slots used.</p>
                        </div>
                        <span class="home-figure"><asp:Label ID="lblSessionCount" runat="server" Text="-" /> upcoming</span>
                        <a class="btn btn-outline-secondary btn-sm" runat="server" href="~/FacilitySession">Open</a>
                    </li>
                    <li class="list-group-item">
                        <div>
                            <h2 class="h5 mb-1">Activity Booking</h2>
                            <p class="small text-muted mb-0">Book guests into activities and sessions.</p>
                        </div>
                        <span class="home-figure"><asp:Label ID="lblBookingCount" runat="server" Text="-" /> active</span>
                        <a class="btn btn-outline-secondary btn-sm" runat="server" href="~/ActivityBooking">Open</a>
                    </li>
                    <li class="list-group-item">
                        <div>
                            <h2 class="h5 mb-1">Coach Assignment</h2>
                            <p class="small text-muted mb-0">Assign coaches to services, dates and time slots.</p>
                        </div>
                        <span class="home-figure"><asp:Label ID="lblCoachCount" runat="server" Text="-" /> upcoming</span>
                        <a class="btn btn-outline-secondary btn-sm" runat="server" href="~/CoachAssignment">Open</a>
                    </li>
                </ul>
            </div>
        </div>
    </div>

</asp:Content>
