<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FacilitySession.aspx.cs" Inherits="SportsServiceApp.FacilitySession" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Facility Session Management - Seri Harmoni Sports Services</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
 
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
 
    <link href="StyleSheetFacilitySession.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
       
        <nav class="navbar navbar-expand-lg navbar-light navbar-custom mb-5">
            <div class="container">
                <a class="navbar-brand fw-semibold fs-4" href="#">SERI HARMONI <span class="fs-6 fw-normal text-muted">| Sports Services</span></a>
                <div class="d-flex align-items-center">
                    <span class="navbar-text me-4 small text-uppercase">
                        Staff: <strong><asp:Label ID="lblUser" runat="server" Text="Guest"></asp:Label></strong>
                    </span>
                    <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn btn-outline-light px-3" OnClick="btnLogout_Click" CausesValidation="false" />
                </div>
            </div>
        </nav>

        <div class="container mb-5">
          
            <div class="text-center mb-5">
                <p class="text-uppercase small text-muted mb-1" style="letter-spacing: 2px;">Department 12 &bull; Operations</p>
                <h1 class="fw-semibold mb-2">Facility Session Management</h1>
                <p class="text-muted small">Schedule, monitor utilisation, and manage sports facility sessions seamlessly.</p>
            </div>

         
            <asp:Label ID="lblMessage" runat="server" CssClass="alert d-block rounded-0" Visible="false"></asp:Label>

            <div class="row g-4 mb-5">
                <div class="col-md-4">
                    <div class="card kpi-card h-100">
                        <div class="card-body py-4 px-4">
                            <h6 class="text-uppercase mb-2">Total Active Sessions</h6>
                            <h3 class="mb-0"><asp:Label ID="lblTotalSessions" runat="server" Text="0"></asp:Label></h3>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card kpi-card kpi-green h-100">
                        <div class="card-body py-4 px-4">
                            <h6 class="text-uppercase mb-2">Average Utilisation Rate</h6>
                            <h3 class="mb-0"><asp:Label ID="lblAvgUtil" runat="server" Text="0.00%"></asp:Label></h3>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card kpi-card kpi-orange h-100">
                        <div class="card-body py-4 px-4">
                            <h6 class="text-uppercase mb-2">Estimated Total Revenue</h6>
                            <h3 class="mb-0">RM <asp:Label ID="lblTotalRevenue" runat="server" Text="0.00"></asp:Label></h3>
                        </div>
                    </div>
                </div>
            </div>

       
            <div class="card mb-5">
                <div class="card-header">
                    <asp:Label ID="lblFormTitle" runat="server" Text="Add New Facility Session"></asp:Label>
                </div>
                <div class="card-body p-4">
                    <asp:HiddenField ID="hfSessionID" runat="server" />
                    <div class="row g-3">
                        <div class="col-md-4">
                            <label class="form-label small text-uppercase text-muted">Sports Facility</label>
                            <asp:DropDownList ID="ddlFacility" runat="server" CssClass="form-select"></asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvFacility" runat="server" ControlToValidate="ddlFacility"
                                InitialValue="" ErrorMessage="Please select a facility." CssClass="text-danger small" Display="Dynamic" />
                        </div>

                        <div class="col-md-4">
                            <label class="form-label small text-uppercase text-muted">Session Date</label>
                            <asp:TextBox ID="txtSessionDate" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvDate" runat="server" ControlToValidate="txtSessionDate"
                                ErrorMessage="Session date is required." CssClass="text-danger small" Display="Dynamic" />
                        </div>

                        <div class="col-md-4">
                            <label class="form-label small text-uppercase text-muted">Session Type</label>
                            <asp:DropDownList ID="ddlSessionType" runat="server" CssClass="form-select">
                                <asp:ListItem Value="">-- Select Type --</asp:ListItem>
                                <asp:ListItem Value="Public Open">Public Open</asp:ListItem>
                                <asp:ListItem Value="Training">Training</asp:ListItem>
                                <asp:ListItem Value="Tournament">Tournament</asp:ListItem>
                                <asp:ListItem Value="Private Booking">Private Booking</asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvType" runat="server" ControlToValidate="ddlSessionType"
                                InitialValue="" ErrorMessage="Session type is required." CssClass="text-danger small" Display="Dynamic" />
                        </div>

                        <div class="col-md-3">
                            <label class="form-label small text-uppercase text-muted">Start Time</label>
                            <asp:TextBox ID="txtStartTime" runat="server" TextMode="Time" CssClass="form-control"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvStart" runat="server" ControlToValidate="txtStartTime"
                                ErrorMessage="Start time is required." CssClass="text-danger small" Display="Dynamic" />
                        </div>

                        <div class="col-md-3">
                            <label class="form-label small text-uppercase text-muted">End Time</label>
                            <asp:TextBox ID="txtEndTime" runat="server" TextMode="Time" CssClass="form-control"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvEnd" runat="server" ControlToValidate="txtEndTime"
                                ErrorMessage="End time is required." CssClass="text-danger small" Display="Dynamic" />
                        </div>

                        <div class="col-md-2">
                            <label class="form-label small text-uppercase text-muted">Max Slots</label>
                            <asp:TextBox ID="txtMaxSlots" runat="server" TextMode="Number" CssClass="form-control"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvMax" runat="server" ControlToValidate="txtMaxSlots"
                                ErrorMessage="Required." CssClass="text-danger small" Display="Dynamic" />
                            <asp:RangeValidator ID="rvMax" runat="server" ControlToValidate="txtMaxSlots" MinimumValue="1" MaximumValue="200"
                                Type="Integer" ErrorMessage="Must be 1 - 200." CssClass="text-danger small" Display="Dynamic" />
                        </div>

                        <div class="col-md-2">
                            <label class="form-label small text-uppercase text-muted">Booked Slots</label>
                            <asp:TextBox ID="txtBookedSlots" runat="server" TextMode="Number" CssClass="form-control" Text="0"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvBooked" runat="server" ControlToValidate="txtBookedSlots"
                                ErrorMessage="Required." CssClass="text-danger small" Display="Dynamic" />
                            <asp:RangeValidator ID="rvBooked" runat="server" ControlToValidate="txtBookedSlots" MinimumValue="0" MaximumValue="200"
                                Type="Integer" ErrorMessage="Invalid slots." CssClass="text-danger small" Display="Dynamic" />
                        </div>

                        <div class="col-md-2">
                            <label class="form-label small text-uppercase text-muted">Status</label>
                            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                                <asp:ListItem Value="Scheduled">Scheduled</asp:ListItem>
                                <asp:ListItem Value="Ongoing">Ongoing</asp:ListItem>
                                <asp:ListItem Value="Completed">Completed</asp:ListItem>
                                <asp:ListItem Value="Cancelled">Cancelled</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>

                    <div class="mt-4 pt-2">
                        <asp:Button ID="btnSave" runat="server" Text="Save Session" CssClass="btn btn-primary" OnClick="btnSave_Click" />
                        <asp:Button ID="btnClear" runat="server" Text="Reset Form" CssClass="btn btn-outline-secondary ms-2 px-4" OnClick="btnClear_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>


            <div class="card mb-4">
                <div class="card-body p-4">
                    <div class="row g-3 align-items-end">
                        <div class="col-md-5">
                            <label class="form-label small text-uppercase text-muted">Search by Facility or Session Type</label>
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="e.g. Futsal, Training..."></asp:TextBox>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small text-uppercase text-muted">Filter by Status</label>
                            <asp:DropDownList ID="ddlFilterStatus" runat="server" CssClass="form-select">
                                <asp:ListItem Value="ALL">All Status</asp:ListItem>
                                <asp:ListItem Value="Scheduled">Scheduled</asp:ListItem>
                                <asp:ListItem Value="Ongoing">Ongoing</asp:ListItem>
                                <asp:ListItem Value="Completed">Completed</asp:ListItem>
                                <asp:ListItem Value="Cancelled">Cancelled</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="col-md-4">
                            <asp:Button ID="btnSearch" runat="server" Text="Apply Filter" CssClass="btn btn-primary" OnClick="btnSearch_Click" CausesValidation="false" />
                            <asp:Button ID="btnResetFilter" runat="server" Text="Show All" CssClass="btn btn-outline-secondary ms-2" OnClick="btnResetFilter_Click" CausesValidation="false" />
                        </div>
                    </div>
                </div>
            </div>

 
            <div class="card">
                <div class="card-header">
                    Session Schedule Overview
                </div>
                <div class="card-body p-0 table-responsive">
                    <asp:GridView ID="gvSessions" runat="server" AutoGenerateColumns="False" 
                        CssClass="table table-hover align-middle mb-0"
                        DataKeyNames="SessionID" OnRowCommand="gvSessions_RowCommand"
                        EmptyDataText="No facility sessions found.">
                        <HeaderStyle CssClass="table-primary" />
                        <Columns>
                            <asp:BoundField DataField="SessionID" HeaderText="ID" />
                            <asp:BoundField DataField="FacilityName" HeaderText="Facility" />
                            <asp:BoundField DataField="SessionDate" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy}" />
                            <asp:BoundField DataField="StartTime" HeaderText="Start" />
                            <asp:BoundField DataField="EndTime" HeaderText="End" />
                            <asp:BoundField DataField="SessionType" HeaderText="Type" />
                            <asp:BoundField DataField="DurationHours" HeaderText="Duration (Hrs)" DataFormatString="{0:N2}" />
                            <asp:TemplateField HeaderText="Slots">
                                <ItemTemplate>
                                    <%# Eval("BookedSlots") %> / <%# Eval("MaxSlots") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="UtilisationPct" HeaderText="Utilisation (%)" DataFormatString="{0:N1}%" />
                            <asp:BoundField DataField="EstRevenue" HeaderText="Revenue (RM)" DataFormatString="{0:N2}" />
                            <asp:BoundField DataField="Status" HeaderText="Status" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:Button ID="btnEdit" runat="server" Text="Edit" CommandName="EditSession" 
                                        CommandArgument='<%# Eval("SessionID") %>' CssClass="btn btn-outline-secondary btn-sm me-1" CausesValidation="false" />
                                    <asp:Button ID="btnDelete" runat="server" Text="Delete" CommandName="DeleteSession" 
                                        CommandArgument='<%# Eval("SessionID") %>' CssClass="btn btn-outline-danger btn-sm" CausesValidation="false"
                                        OnClientClick="return confirm('Are you sure you want to delete this session?');" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>


        <footer class="text-center py-4 text-muted small border-top" style="border-color: #E6E2DA !important;">
            &copy; 2026 Seri Harmoni Convention and Leisure Centre Sdn. Bhd. &bull; Sports Services Department
        </footer>
    </form>
</body>
</html>