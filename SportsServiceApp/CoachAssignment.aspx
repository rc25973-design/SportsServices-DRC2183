<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CoachAssignment.aspx.cs" Inherits="SportsServiceApp.CoachAssignment" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Coach Assignment - Seri Harmoni Sports Services</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Hanken+Grotesk:wght@400;500;600;700&amp;family=Marcellus&amp;display=swap" rel="stylesheet" />
    <link href="Content/Site.css" rel="stylesheet" />
    <link href="StyleSheetCoachAssignment.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">

        <nav class="site-nav">
            <div class="container d-flex flex-wrap align-items-center">
                <a class="site-brand me-4" runat="server" href="~/">Seri Harmoni</a>
                <div class="d-flex order-3 order-md-0">
                    <a class="nav-link" runat="server" href="~/">Home</a>
                    <a class="nav-link" runat="server" href="~/About">About</a>
                    <a class="nav-link" runat="server" href="~/Contact">Contact</a>
                </div>
                <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn ms-auto" OnClick="btnLogout_Click" CausesValidation="false" />
            </div>
        </nav>

        <header class="ca-hero">
            <h1>Coach Assignment</h1>
            <p>Assign coaches to sports services, sessions and time slots.</p>
        </header>

        <div class="container ca-main">

            <asp:Label ID="lblMessage" runat="server" Visible="false" role="alert"></asp:Label>

            <div>
                <!-- Form -->
                <div>
                    <div class="ca-form">
                        <h2 class="ca-card-title"><asp:Label ID="lblFormTitle" runat="server" Text="New Assignment"></asp:Label></h2>
                        <asp:HiddenField ID="hfAssignmentID" runat="server" />

                        <div class="row g-4">
                        <div class="col-md-6 col-lg-4">
                            <label class="ca-label" for="<%= ddlCoach.ClientID %>">Coach</label>
                            <asp:DropDownList ID="ddlCoach" runat="server" CssClass="form-select ca-input"></asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvCoach" runat="server" ControlToValidate="ddlCoach" InitialValue="" ErrorMessage="Please select a coach." CssClass="ca-error" Display="Dynamic" />
                        </div>

                        <div class="col-md-6 col-lg-4">
                            <label class="ca-label" for="<%= txtServiceName.ClientID %>">Service / Session</label>
                            <asp:TextBox ID="txtServiceName" runat="server" ValidateRequestMode="Disabled" CssClass="form-control ca-input" MaxLength="100" placeholder="e.g. Junior Badminton Clinic"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvService" runat="server" ControlToValidate="txtServiceName" ErrorMessage="Service name is required." CssClass="ca-error" Display="Dynamic" />
                        </div>

                        <div class="col-md-6 col-lg-4">
                            <label class="ca-label" for="<%= txtDate.ClientID %>">Date</label>
                            <asp:TextBox ID="txtDate" runat="server" CssClass="form-control ca-input" TextMode="Date"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvDate" runat="server" ControlToValidate="txtDate" ErrorMessage="Date is required." CssClass="ca-error" Display="Dynamic" />
                        </div>

                        <div class="col-md-6 col-lg-4">
                            <label class="ca-label" for="<%= ddlTimeSlot.ClientID %>">Time Slot</label>
                            <asp:DropDownList ID="ddlTimeSlot" runat="server" CssClass="form-select ca-input">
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
                            <asp:RequiredFieldValidator ID="rfvTimeSlot" runat="server" ControlToValidate="ddlTimeSlot" InitialValue="" ErrorMessage="Time slot is required." CssClass="ca-error" Display="Dynamic" />
                        </div>

                        <div class="col-md-6 col-lg-4">
                            <label class="ca-label" for="<%= txtLocation.ClientID %>">Location</label>
                            <asp:TextBox ID="txtLocation" runat="server" ValidateRequestMode="Disabled" CssClass="form-control ca-input" MaxLength="100" placeholder="e.g. Badminton Court A"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvLocation" runat="server" ControlToValidate="txtLocation" ErrorMessage="Location is required." CssClass="ca-error" Display="Dynamic" />
                        </div>

                        <div class="col-md-6 col-lg-4">
                            <label class="ca-label" for="<%= ddlStatus.ClientID %>">Status</label>
                            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select ca-input">
                                <asp:ListItem>Scheduled</asp:ListItem>
                                <asp:ListItem>Ongoing</asp:ListItem>
                                <asp:ListItem>Completed</asp:ListItem>
                                <asp:ListItem>Cancelled</asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="col-12">
                            <label class="ca-label" for="<%= txtRemarks.ClientID %>">Remarks</label>
                            <asp:TextBox ID="txtRemarks" runat="server" ValidateRequestMode="Disabled" CssClass="form-control ca-input" TextMode="MultiLine" Rows="3" MaxLength="250"></asp:TextBox>
                            <asp:RegularExpressionValidator ID="revRemarks" runat="server" ControlToValidate="txtRemarks" ValidationExpression="^[\s\S]{0,250}$" ErrorMessage="Remarks must be 250 characters or fewer." CssClass="ca-error" Display="Dynamic" />
                        </div>

                        <div class="col-12 d-flex gap-3">
                            <asp:Button ID="btnSave" runat="server" Text="Assign Coach" CssClass="btn ca-btn-primary" OnClick="btnSave_Click" />
                            <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn" OnClick="btnClear_Click" CausesValidation="false" />
                        </div>
                        </div>
                    </div>
                </div>

                <!-- Grid -->
                <div>
                    <div class="ca-list">
                        <h2 class="ca-card-title">Current Assignments</h2>
                        <div>
                            <asp:GridView ID="gvAssignments" runat="server" AutoGenerateColumns="False" CssClass="table ca-table"
                                GridLines="None" DataKeyNames="AssignmentID" OnRowCommand="gvAssignments_RowCommand"
                                EmptyDataText="No coach assignments yet.">
                                <Columns>
                                    <asp:BoundField DataField="AssignmentID" HeaderText="ID" />
                                    <asp:TemplateField HeaderText="Coach">
                                        <ItemTemplate>
                                            <div class="fw-semibold"><%#: Eval("FullName") %></div>
                                            <div class="ca-muted"><%#: Eval("Specialty") %></div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Service">
                                        <ItemTemplate>
                                            <div><%#: Eval("ServiceName") %></div>
                                            <div class="ca-muted ca-remarks"><%#: Eval("Remarks") %></div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="AssignedDate" HeaderText="Date" DataFormatString="{0:dd MMM yyyy}" />
                                    <asp:BoundField DataField="TimeSlot" HeaderText="Time" />
                                    <asp:BoundField DataField="Location" HeaderText="Location" />
                                    <asp:TemplateField HeaderText="Status">
                                        <ItemTemplate>
                                            <span class='ca-badge ca-badge-<%#: Eval("Status").ToString().ToLower() %>'><%#: Eval("Status") %></span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Actions">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkEdit" runat="server" CommandName="EditAssignment" CommandArgument='<%# Eval("AssignmentID") %>' CssClass="ca-link" CausesValidation="false">Edit</asp:LinkButton>
                                            <asp:LinkButton ID="lnkDelete" runat="server" CommandName="DeleteAssignment" CommandArgument='<%# Eval("AssignmentID") %>' CssClass="ca-link ca-link-danger" CausesValidation="false"
                                                OnClientClick="return confirm('Delete this coach assignment?');">Delete</asp:LinkButton>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
