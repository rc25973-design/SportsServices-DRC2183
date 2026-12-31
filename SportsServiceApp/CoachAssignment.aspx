<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CoachAssignment.aspx.cs" Inherits="SportsServiceApp.CoachAssignment" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Coach Assignment - Seri Harmoni Sports Services</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="StyleSheetFacilitySession.css" rel="stylesheet" />
    <link href="Content/Site.css?v=3" rel="stylesheet" />
    <link href="StyleSheetCoachAssignment.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">

        <nav class="navbar navbar-light navbar-custom mb-5">
            <div class="container">
                <a class="navbar-brand fw-semibold fs-4" runat="server" href="~/">SERI HARMONI <span class="fs-6 fw-normal text-muted">| Sports Services</span></a>
                <div class="d-flex flex-wrap align-items-center">
                    <a class="nav-link" runat="server" href="~/">Home</a>
                    <a class="nav-link" runat="server" href="~/SportsFacility">Facilities</a>
                    <a class="nav-link" runat="server" href="~/FacilitySession">Sessions</a>
                    <a class="nav-link" runat="server" href="~/ActivityBooking">Bookings</a>
                    <a class="nav-link active" runat="server" href="~/CoachAssignment" aria-current="page">Coaches</a>
                    <span class="staff-name text-muted ms-3">Staff: <strong><asp:Label ID="lblStaff" runat="server" /></strong></span>
                    <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn btn-outline-light px-3 ms-3" OnClick="btnLogout_Click" CausesValidation="false" />
                </div>
            </div>
        </nav>

        <div class="container mb-5">

            <div class="text-center mb-5">
                <h1 class="fw-semibold mb-2">Coach Assignment</h1>
                <p class="text-muted small">Assign coaches to sports services, sessions and time slots.</p>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert d-block rounded-0" Visible="false" role="alert"></asp:Label>

            <!-- Form -->
            <div class="card mb-5">
                <div class="card-header">
                    <asp:Label ID="lblFormTitle" runat="server" Text="New Assignment"></asp:Label>
                </div>
                <div class="card-body p-4">
                    <asp:HiddenField ID="hfAssignmentID" runat="server" />

                    <div class="row g-3">
                        <div class="col-md-6 col-lg-4">
                            <label class="form-label small text-uppercase text-muted" for="<%= ddlCoach.ClientID %>">Coach</label>
                            <asp:DropDownList ID="ddlCoach" runat="server" CssClass="form-select"></asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvCoach" runat="server" ControlToValidate="ddlCoach" InitialValue="" ErrorMessage="Please select a coach." CssClass="text-danger small" Display="Dynamic" />
                        </div>

                        <div class="col-md-6 col-lg-4">
                            <label class="form-label small text-uppercase text-muted" for="<%= txtServiceName.ClientID %>">Service / Session</label>
                            <asp:TextBox ID="txtServiceName" runat="server" ValidateRequestMode="Disabled" CssClass="form-control" MaxLength="100" placeholder="e.g. Junior Badminton Clinic"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvService" runat="server" ControlToValidate="txtServiceName" ErrorMessage="Service name is required." CssClass="text-danger small" Display="Dynamic" />
                        </div>

                        <div class="col-md-6 col-lg-4">
                            <label class="form-label small text-uppercase text-muted" for="<%= txtDate.ClientID %>">Date</label>
                            <asp:TextBox ID="txtDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvDate" runat="server" ControlToValidate="txtDate" ErrorMessage="Date is required." CssClass="text-danger small" Display="Dynamic" />
                        </div>

                        <div class="col-md-6 col-lg-4">
                            <label class="form-label small text-uppercase text-muted" for="<%= ddlTimeSlot.ClientID %>">Time Slot</label>
                            <asp:DropDownList ID="ddlTimeSlot" runat="server" CssClass="form-select">
                                <asp:ListItem Value="">-- Select Time Slot --</asp:ListItem>
                                <asp:ListItem>08:00 - 10:00</asp:ListItem>
                                <asp:ListItem>09:00 - 11:00</asp:ListItem>
                                <asp:ListItem>10:00 - 12:00</asp:ListItem>
                                <asp:ListItem>14:00 - 16:00</asp:ListItem>
                                <asp:ListItem>14:00 - 17:00</asp:ListItem>
                                <asp:ListItem>16:00 - 18:00</asp:ListItem>
                                <asp:ListItem>18:00 - 20:00</asp:ListItem>
                                <asp:ListItem>20:00 - 22:00</asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvTimeSlot" runat="server" ControlToValidate="ddlTimeSlot" InitialValue="" ErrorMessage="Time slot is required." CssClass="text-danger small" Display="Dynamic" />
                        </div>

                        <div class="col-md-6 col-lg-4">
                            <label class="form-label small text-uppercase text-muted" for="<%= txtLocation.ClientID %>">Location</label>
                            <asp:TextBox ID="txtLocation" runat="server" ValidateRequestMode="Disabled" CssClass="form-control" MaxLength="100" placeholder="e.g. Badminton Court A"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvLocation" runat="server" ControlToValidate="txtLocation" ErrorMessage="Location is required." CssClass="text-danger small" Display="Dynamic" />
                        </div>

                        <div class="col-md-6 col-lg-4">
                            <label class="form-label small text-uppercase text-muted" for="<%= ddlStatus.ClientID %>">Status</label>
                            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                                <asp:ListItem>Scheduled</asp:ListItem>
                                <asp:ListItem>Ongoing</asp:ListItem>
                                <asp:ListItem>Completed</asp:ListItem>
                                <asp:ListItem>Cancelled</asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="col-12">
                            <label class="form-label small text-uppercase text-muted" for="<%= txtRemarks.ClientID %>">Remarks</label>
                            <asp:TextBox ID="txtRemarks" runat="server" ValidateRequestMode="Disabled" CssClass="form-control" TextMode="MultiLine" Rows="3" MaxLength="250"></asp:TextBox>
                            <asp:RegularExpressionValidator ID="revRemarks" runat="server" ControlToValidate="txtRemarks" ValidationExpression="^[\s\S]{0,250}$" ErrorMessage="Remarks must be 250 characters or fewer." CssClass="text-danger small" Display="Dynamic" />
                        </div>
                    </div>

                    <div class="mt-4 pt-2">
                        <asp:Button ID="btnSave" runat="server" Text="Assign Coach" CssClass="btn btn-primary" OnClick="btnSave_Click" />
                        <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-outline-secondary ms-2 px-4" OnClick="btnClear_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>

            <!-- Grid -->
            <div class="card">
                <div class="card-header">Current Assignments</div>
                <div class="card-body p-0 table-responsive">
                    <asp:GridView ID="gvAssignments" runat="server" AutoGenerateColumns="False" CssClass="table table-hover align-middle mb-0"
                        GridLines="None" DataKeyNames="AssignmentID" OnRowCommand="gvAssignments_RowCommand"
                        EmptyDataText="No coach assignments yet.">
                        <HeaderStyle CssClass="table-primary" />
                        <Columns>
                            <asp:BoundField DataField="AssignmentID" HeaderText="ID" />
                            <asp:TemplateField HeaderText="Coach">
                                <ItemTemplate>
                                    <div class="fw-semibold"><%#: Eval("FullName") %></div>
                                    <div class="small text-muted"><%#: Eval("Specialty") %></div>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Service">
                                <ItemTemplate>
                                    <div><%#: Eval("ServiceName") %></div>
                                    <div class="small text-muted ca-remarks"><%#: Eval("Remarks") %></div>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="AssignedDate" HeaderText="Date" DataFormatString="{0:dd/MM/yyyy}" />
                            <asp:BoundField DataField="TimeSlot" HeaderText="Time" />
                            <asp:BoundField DataField="Location" HeaderText="Location" />
                            <asp:BoundField DataField="Status" HeaderText="Status" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton ID="lnkEdit" runat="server" CommandName="EditAssignment" CommandArgument='<%# Eval("AssignmentID") %>' CssClass="btn btn-outline-secondary btn-sm me-1" CausesValidation="false">Edit</asp:LinkButton>
                                    <asp:LinkButton ID="lnkDelete" runat="server" CommandName="DeleteAssignment" CommandArgument='<%# Eval("AssignmentID") %>' CssClass="btn btn-outline-danger btn-sm" CausesValidation="false"
                                        OnClientClick="return confirm('Delete this coach assignment?');">Delete</asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>

        <footer class="text-center py-4 text-muted small border-top">
            &copy; 2026 Seri Harmoni Convention and Leisure Centre Sdn. Bhd. &bull; Sports Services Department
        </footer>
    </form>
</body>
</html>
