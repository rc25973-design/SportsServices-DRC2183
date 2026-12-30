<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SportsFacility.aspx.cs" Inherits="SportsServiceApp.SportsFacility" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Sports Facility Management - Seri Harmoni Sports Services</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="StyleSheetFacilitySession.css" rel="stylesheet" />
    <link href="StyleSheetSportsFacility.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">

        <nav class="navbar navbar-expand-lg navbar-light navbar-custom mb-5">
            <div class="container">
                <a class="navbar-brand fw-semibold fs-4" href="#">SERI HARMONI <span class="fs-6 fw-normal text-muted">Sports Services</span></a>
                <div class="d-flex align-items-center">
                    <span class="navbar-text me-4 small text-uppercase">
                        Staff: <strong><asp:Label ID="lblUser" runat="server" Text="Guest"></asp:Label></strong>
                    </span>
                    <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn btn-outline-light px-3" OnClick="btnLogout_Click" CausesValidation="false" UseSubmitBehavior="false"   />
                </div>
            </div>
        </nav>

        <div class="container mb-5">

            <div class="text-center mb-5">
                <p class="text-uppercase small text-muted mb-1" style="letter-spacing: 2px;">Department 12 | Operations</p>
                <h1 class="fw-semibold mb-2">Sports Facility Management</h1>
                <p class="text-muted small">Manage sports venues, capacities, hourly rates, and operational status.</p>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert d-block rounded-0" Visible="false"></asp:Label>

            <!-- Summary KPI -->
            <div class="row g-4 mb-5">
                <div class="col-md-4">
                    <div class="card kpi-card h-100">
                        <div class="card-body py-4 px-4">
                            <h6 class="text-uppercase mb-2">Total Facilities</h6>
                            <h3 class="mb-0"><asp:Label ID="lblTotalFacilities" runat="server" Text="0"></asp:Label></h3>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card kpi-card kpi-green h-100">
                        <div class="card-body py-4 px-4">
                            <h6 class="text-uppercase mb-2">Active Facilities</h6>
                            <h3 class="mb-0"><asp:Label ID="lblActiveFacilities" runat="server" Text="0"></asp:Label></h3>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card kpi-card kpi-orange h-100">
                        <div class="card-body py-4 px-4">
                            <h6 class="text-uppercase mb-2">Average Hourly Rate</h6>
                            <h3 class="mb-0">RM <asp:Label ID="lblAvgRate" runat="server" Text="0.00"></asp:Label></h3>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Update Fasiiliti -->
            <div class="card mb-5">
                <div class="card-header">
                    <asp:Label ID="lblFormTitle" runat="server" Text="Add New Sports Facility"></asp:Label>
                </div>
                <div class="card-body p-4">
                    <asp:HiddenField ID="hfFacilityID" runat="server" />
                    <div class="row g-3">
                        <div class="col-md-4">
                            <label class="form-label small text-uppercase text-muted">Facility Name</label>
                            <asp:TextBox ID="txtFacilityName" runat="server" CssClass="form-control" MaxLength="100" placeholder="e.g. Badminton Court B"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvFacilityName" runat="server" ControlToValidate="txtFacilityName"
                                ErrorMessage="Facility name is required." CssClass="val-msg" Display="Dynamic" ValidationGroup="FacilityForm" />
                            <asp:RegularExpressionValidator ID="revFacilityName" runat="server" ControlToValidate="txtFacilityName"
                                ValidationExpression="^[A-Za-z0-9\s\-&amp;().,'/]{3,100}$"
                                ErrorMessage="Use 3-100 valid characters only." CssClass="val-msg" Display="Dynamic" ValidationGroup="FacilityForm" />
                        </div>

                        <div class="col-md-4">
                            <label class="form-label small text-uppercase text-muted">Facility Type</label>
                            <asp:DropDownList ID="ddlFacilityType" runat="server" CssClass="form-select">
                                <asp:ListItem Value="">-- Select Type --</asp:ListItem>
                                <asp:ListItem Value="Indoor Court">Indoor Court</asp:ListItem>
                                <asp:ListItem Value="Outdoor Arena">Outdoor Arena</asp:ListItem>
                                <asp:ListItem Value="Multi-Purpose Hall">Multi-Purpose Hall</asp:ListItem>
                                <asp:ListItem Value="Aquatic">Aquatic</asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvFacilityType" runat="server" ControlToValidate="ddlFacilityType"
                                InitialValue="" ErrorMessage="Please select facility type." CssClass="val-msg" Display="Dynamic" ValidationGroup="FacilityForm" />
                        </div>

                        <div class="col-md-4">
                            <label class="form-label small text-uppercase text-muted">Location Zone</label>
                            <asp:TextBox ID="txtLocationZone" runat="server" CssClass="form-control" MaxLength="100" placeholder="e.g. Block A - Level 1"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvLocationZone" runat="server" ControlToValidate="txtLocationZone"
                                ErrorMessage="Location zone is required." CssClass="val-msg" Display="Dynamic" ValidationGroup="FacilityForm" />
                            <asp:RegularExpressionValidator ID="revLocationZone" runat="server" ControlToValidate="txtLocationZone"
                                ValidationExpression="^[A-Za-z0-9\s\-&amp;().,/]{3,100}$"
                                ErrorMessage="Use 3-100 valid characters only." CssClass="val-msg" Display="Dynamic" ValidationGroup="FacilityForm" />
                        </div>

                        <div class="col-md-4">
                            <label class="form-label small text-uppercase text-muted">Max Capacity (Pax)</label>
                            <asp:TextBox ID="txtMaxCapacity" runat="server" TextMode="Number" CssClass="form-control" min="1" max="500" placeholder="e.g. 20"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvCapacity" runat="server" ControlToValidate="txtMaxCapacity"
                                ErrorMessage="Max capacity is required." CssClass="val-msg" Display="Dynamic" ValidationGroup="FacilityForm" />
                            <asp:RangeValidator ID="rvCapacity" runat="server" ControlToValidate="txtMaxCapacity"
                                MinimumValue="1" MaximumValue="500" Type="Integer"
                                ErrorMessage="Capacity must be between 1 and 500." CssClass="val-msg" Display="Dynamic" ValidationGroup="FacilityForm" />
                        </div>

                        <div class="col-md-4">
                            <label class="form-label small text-uppercase text-muted">Hourly Rate (RM)</label>
                            <asp:TextBox ID="txtHourlyRate" runat="server" TextMode="Number" step="0.01" min="1" max="10000" CssClass="form-control" placeholder="e.g. 50.00"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvRate" runat="server" ControlToValidate="txtHourlyRate"
                                ErrorMessage="Hourly rate is required." CssClass="val-msg" Display="Dynamic" ValidationGroup="FacilityForm" />
                            <asp:RangeValidator ID="rvRate" runat="server" ControlToValidate="txtHourlyRate"
                                MinimumValue="1" MaximumValue="10000" Type="Double"
                                ErrorMessage="Rate must be between RM 1.00 and RM 10,000.00." CssClass="val-msg" Display="Dynamic" ValidationGroup="FacilityForm" />
                        </div>

                        <div class="col-md-4">
                            <label class="form-label small text-uppercase text-muted">Operational Status</label>
                            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                                <asp:ListItem Value="Active">Active</asp:ListItem>
                                <asp:ListItem Value="Maintenance">Maintenance</asp:ListItem>
                                <asp:ListItem Value="Closed">Closed</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>

                    <div class="mt-4 pt-2">
                        <asp:Button ID="btnSave" runat="server" Text="Save Facility" CssClass="btn btn-primary"
                            ValidationGroup="FacilityForm" OnClientClick="return validateFacilityForm();" OnClick="btnSave_Click" />
                        <asp:Button ID="btnClear" runat="server" Text="Reset Form" CssClass="btn btn-outline-secondary ms-2 px-4"
                            OnClick="btnClear_Click" CausesValidation="false" />
                    </div>
                </div>
            </div>

            <!-- Kira estimate sewa -->
            <div class="card mb-5">
                <div class="card-header">Rental Rate and Charge Estimator</div>
                <div class="card-body p-4">
                    <div class="row g-3 align-items-end">
                        <div class="col-md-4">
                            <label class="form-label small text-uppercase text-muted">Select Facility</label>
                            <asp:DropDownList ID="ddlEstFacility" runat="server" CssClass="form-select"></asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvEstFacility" runat="server" ControlToValidate="ddlEstFacility"
                                InitialValue="" ErrorMessage="Choose a facility." CssClass="val-msg" Display="Dynamic" ValidationGroup="EstimatorForm" />
                        </div>

                        <div class="col-md-2">
                            <label class="form-label small text-uppercase text-muted">Hours (1 - 24)</label>
                            <asp:TextBox ID="txtEstHours" runat="server" TextMode="Number" min="1" max="24" CssClass="form-control" Text="2"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvEstHours" runat="server" ControlToValidate="txtEstHours"
                                ErrorMessage="Required." CssClass="val-msg" Display="Dynamic" ValidationGroup="EstimatorForm" />
                            <asp:RangeValidator ID="rvEstHours" runat="server" ControlToValidate="txtEstHours"
                                MinimumValue="1" MaximumValue="24" Type="Integer"
                                ErrorMessage="1 - 24 hrs only." CssClass="val-msg" Display="Dynamic" ValidationGroup="EstimatorForm" />
                        </div>

                        <div class="col-md-3">
                            <label class="form-label small text-uppercase text-muted">Booking Category</label>
                            <asp:DropDownList ID="ddlEstCategory" runat="server" CssClass="form-select">
                                <asp:ListItem Value="Public">Public (Standard Rate)</asp:ListItem>
                                <asp:ListItem Value="Member">Student / Member (-15%)</asp:ListItem>
                                <asp:ListItem Value="Tournament">Tournament (+20%)</asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="col-md-3">
                            <div class="sf-check pb-2">
                                <asp:CheckBox ID="chkPeakHour" runat="server" Text="Peak / Weekend (+10%)" />
                            </div>
                        </div>
                    </div>

                    <div class="mt-3 d-flex flex-wrap align-items-center gap-3">
                        <asp:Button ID="btnCalculate" runat="server" Text="Calculate Estimate" CssClass="btn btn-primary"
                            ValidationGroup="EstimatorForm" OnClientClick="return validateEstimatorForm();" OnClick="btnCalculate_Click" />
                        <span class="small text-muted">Tip: Bookings of 4 hours or more receive a 5% bulk discount on base charge.</span>
                    </div>

                    <asp:Panel ID="pnlEstimateResult" runat="server" Visible="false" CssClass="sf-estimate-box">
                        <div class="mb-2 fw-semibold">
                            <asp:Label ID="lblEstSummary" runat="server"></asp:Label>
                        </div>
                        <div class="sf-estimate-row">
                            <span>Base Charge</span>
                            <span><asp:Label ID="lblEstBase" runat="server"></asp:Label></span>
                        </div>
                        <div class="sf-estimate-row">
                            <span>Category Adjustment</span>
                            <span><asp:Label ID="lblEstCategoryAdj" runat="server"></asp:Label></span>
                        </div>
                        <div class="sf-estimate-row">
                            <span>Peak Hour / Weekend Surcharge</span>
                            <span><asp:Label ID="lblEstPeak" runat="server"></asp:Label></span>
                        </div>
                        <div class="sf-estimate-row">
                            <span>Bulk Discount (&ge; 4 hrs)</span>
                            <span><asp:Label ID="lblEstBulk" runat="server"></asp:Label></span>
                        </div>
                        <div class="sf-estimate-total">
                            <span>Estimated Total</span>
                            <span><asp:Label ID="lblEstTotal" runat="server"></asp:Label></span>
                        </div>
                        <div class="mt-2 small text-muted">
                            <asp:Label ID="lblEstNote" runat="server"></asp:Label>
                        </div>
                    </asp:Panel>
                </div>
            </div>

            <!-- search & filter -->
            <div class="card mb-4">
                <div class="card-body p-4">
                    <div class="row g-3 align-items-end">
                        <div class="col-md-4">
                            <label class="form-label small text-uppercase text-muted">Search by Name or Zone</label>
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="e.g. Badminton, Block A..."></asp:TextBox>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small text-uppercase text-muted">Filter by Type</label>
                            <asp:DropDownList ID="ddlFilterType" runat="server" CssClass="form-select">
                                <asp:ListItem Value="ALL">All Types</asp:ListItem>
                                <asp:ListItem Value="Indoor Court">Indoor Court</asp:ListItem>
                                <asp:ListItem Value="Outdoor Arena">Outdoor Arena</asp:ListItem>
                                <asp:ListItem Value="Multi-Purpose Hall">Multi-Purpose Hall</asp:ListItem>
                                <asp:ListItem Value="Aquatic">Aquatic</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="col-md-2">
                            <label class="form-label small text-uppercase text-muted">Status</label>
                            <asp:DropDownList ID="ddlFilterStatus" runat="server" CssClass="form-select">
                                <asp:ListItem Value="ALL">All Status</asp:ListItem>
                                <asp:ListItem Value="Active">Active</asp:ListItem>
                                <asp:ListItem Value="Maintenance">Maintenance</asp:ListItem>
                                <asp:ListItem Value="Closed">Closed</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="col-md-3">
                            <asp:Button ID="btnSearch" runat="server" Text="Apply Filter" CssClass="btn btn-primary" OnClick="btnSearch_Click" CausesValidation="false" />
                            <asp:Button ID="btnResetFilter" runat="server" Text="Show All" CssClass="btn btn-outline-secondary ms-2" OnClick="btnResetFilter_Click" CausesValidation="false" />
                        </div>
                    </div>
                </div>
            </div>

            <!-- jadual fasiliti -->
            <div class="card">
                <div class="card-header">Facility Directory Overview</div>
                <div class="card-body p-0 table-responsive">
                    <asp:GridView ID="gvFacilities" runat="server" AutoGenerateColumns="False"
                        CssClass="table table-hover align-middle mb-0"
                        DataKeyNames="FacilityID" OnRowCommand="gvFacilities_RowCommand"
                        EmptyDataText="No sports facilities found.">
                        <HeaderStyle CssClass="table-primary" />
                        <Columns>
                            <asp:BoundField DataField="FacilityID" HeaderText="ID" />
                            <asp:BoundField DataField="FacilityName" HeaderText="Facility Name" />
                            <asp:BoundField DataField="FacilityType" HeaderText="Type" />
                            <asp:BoundField DataField="LocationZone" HeaderText="Location Zone" />
                            <asp:BoundField DataField="MaxCapacity" HeaderText="Capacity" />
                            <asp:BoundField DataField="HourlyRate" HeaderText="Rate / Hr (RM)" DataFormatString="{0:N2}" />
                            <asp:BoundField DataField="DailyEst8Hr" HeaderText="8h Est. (RM)" DataFormatString="{0:N2}" />
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class='sf-badge sf-badge-<%#: Eval("Status").ToString().ToLower() %>'><%#: Eval("Status") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:Button ID="btnEdit" runat="server" Text="Edit" CommandName="EditFacility"
                                        CommandArgument='<%# Eval("FacilityID") %>' CssClass="btn btn-outline-secondary btn-sm me-1" CausesValidation="false" />
                                    <asp:Button ID="btnDelete" runat="server" Text="Delete" CommandName="DeleteFacility"
                                        CommandArgument='<%# Eval("FacilityID") %>' CssClass="btn btn-outline-danger btn-sm" CausesValidation="false"
                                        OnClientClick="return confirm('Are you sure you want to delete this facility?');" />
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

    <script type="text/javascript">
        function validateFacilityForm() {
            if (typeof (Page_ClientValidate) === 'function') {
                if (!Page_ClientValidate('FacilityForm')) {
                    return false;
                }
            }

            var name = document.getElementById('<%= txtFacilityName.ClientID %>').value.trim();
            var zone = document.getElementById('<%= txtLocationZone.ClientID %>').value.trim();
            var cap = parseInt(document.getElementById('<%= txtMaxCapacity.ClientID %>').value, 10);
            var rate = parseFloat(document.getElementById('<%= txtHourlyRate.ClientID %>').value);

            if (name.length < 3) {
                alert('Facility name must be at least 3 characters.');
                return false;
            }
            if (zone.length < 3) {
                alert('Location zone must be at least 3 characters.');
                return false;
            }
            if (isNaN(cap) || cap < 1 || cap > 500) {
                alert('Max capacity must be between 1 and 500.');
                return false;
            }
            if (isNaN(rate) || rate < 1 || rate > 10000) {
                alert('Hourly rate must be between RM 1.00 and RM 10,000.00.');
                return false;
            }
            return true;
        }

        function validateEstimatorForm() {
            if (typeof (Page_ClientValidate) === 'function') {
                if (!Page_ClientValidate('EstimatorForm')) {
                    return false;
                }
            }

            var hrs = parseInt(document.getElementById('<%= txtEstHours.ClientID %>').value, 10);
            if (isNaN(hrs) || hrs < 1 || hrs > 24) {
                alert('Booking duration must be between 1 and 24 hours.');
                return false;
            }
            return true;
        }
    </script>
</body>
</html>
