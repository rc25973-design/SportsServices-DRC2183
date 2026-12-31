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
                <a class="navbar-brand fw-semibold fs-4" href="#">SERI HARMONI <span class="fs-6 fw-normal text-muted">| Sports Services</span></a>
                <div class="d-flex align-items-center">
                    <span class="navbar-text me-4 small text-uppercase">
                        Staff: <strong><asp:Label ID="lblUser" runat="server" Text="Guest"></asp:Label></strong>
                    </span>
                    <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn btn-outline-light px-3"
                        OnClick="btnLogout_Click" CausesValidation="false" UseSubmitBehavior="false" />
                </div>
            </div>
        </nav>

        <div class="container mb-5">

            <div class="text-center mb-5">
                <p class="text-uppercase small text-muted mb-1" style="letter-spacing: 2px;">Department 12 | Operations</p>
                <h1 class="fw-semibold mb-2">Sports Facility Management</h1>
                <p class="text-muted small">Manage sports venues, capacities, hourly rates, and operational status.</p>
            </div>

            <asp:Label ID="lblMsg" runat="server" CssClass="alert d-block rounded-0" Visible="false"></asp:Label>

            <!-- Summary KPI -->
            <div class="row g-4 mb-5">
                <div class="col-md-4">
                    <div class="card kpi-card h-100">
                        <div class="card-body py-4 px-4">
                            <h6 class="text-uppercase mb-2">Total Facilities</h6>
                            <h3 class="mb-0"><asp:Label ID="lblTotal" runat="server" Text="0"></asp:Label></h3>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card kpi-card kpi-green h-100">
                        <div class="card-body py-4 px-4">
                            <h6 class="text-uppercase mb-2">Active Facilities</h6>
                            <h3 class="mb-0"><asp:Label ID="lblActive" runat="server" Text="0"></asp:Label></h3>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card kpi-card kpi-orange h-100">
                        <div class="card-body py-4 px-4">
                            <h6 class="text-uppercase mb-2">Average Hourly Rate</h6>
                            <h3 class="mb-0">RM <asp:Label ID="lblAvg" runat="server" Text="0.00"></asp:Label></h3>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Form Add atau Edit -->
            <div class="card mb-5">
                <div class="card-header">
                    <asp:Label ID="lblFormTitle" runat="server" Text="Add New Sports Facility"></asp:Label>
                </div>
                <div class="card-body p-4">
                    <asp:Panel ID="pnlForm" runat="server" DefaultButton="btnSave">
                        <asp:HiddenField ID="hfId" runat="server" />
                        <div class="row g-3">
                            <div class="col-md-4">
                                <label class="form-label small text-uppercase text-muted">Facility Name</label>
                                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" MaxLength="100" placeholder="e.g. Badminton Court B"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName"
                                    ErrorMessage="Facility name is required." CssClass="err-text" Display="Dynamic" ValidationGroup="saveGroup" />
                            </div>

                            <div class="col-md-4">
                                <label class="form-label small text-uppercase text-muted">Facility Type</label>
                                <asp:DropDownList ID="ddlType" runat="server" CssClass="form-select">
                                    <asp:ListItem Value="">-- Select Type --</asp:ListItem>
                                    <asp:ListItem Value="Indoor Court">Indoor Court</asp:ListItem>
                                    <asp:ListItem Value="Outdoor Arena">Outdoor Arena</asp:ListItem>
                                    <asp:ListItem Value="Multi-Purpose Hall">Multi-Purpose Hall</asp:ListItem>
                                    <asp:ListItem Value="Aquatic">Aquatic</asp:ListItem>
                                </asp:DropDownList>
                                <asp:RequiredFieldValidator ID="rfvType" runat="server" ControlToValidate="ddlType"
                                    InitialValue="" ErrorMessage="Please select facility type." CssClass="err-text" Display="Dynamic" ValidationGroup="saveGroup" />
                            </div>

                            <div class="col-md-4">
                                <label class="form-label small text-uppercase text-muted">Location Zone</label>
                                <asp:TextBox ID="txtZone" runat="server" CssClass="form-control" MaxLength="100" placeholder="e.g. Block A - Level 1"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvZone" runat="server" ControlToValidate="txtZone"
                                    ErrorMessage="Location zone is required." CssClass="err-text" Display="Dynamic" ValidationGroup="saveGroup" />
                            </div>

                            <div class="col-md-4">
                                <label class="form-label small text-uppercase text-muted">Max Capacity (Pax)</label>
                                <asp:TextBox ID="txtCap" runat="server" TextMode="Number" CssClass="form-control" min="1" max="500" placeholder="e.g. 20"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvCap" runat="server" ControlToValidate="txtCap"
                                    ErrorMessage="Max capacity is required." CssClass="err-text" Display="Dynamic" ValidationGroup="saveGroup" />
                                <asp:RangeValidator ID="rvCap" runat="server" ControlToValidate="txtCap"
                                    MinimumValue="1" MaximumValue="500" Type="Integer"
                                    ErrorMessage="Enter 1 to 500 only." CssClass="err-text" Display="Dynamic" ValidationGroup="saveGroup" />
                            </div>

                            <div class="col-md-4">
                                <label class="form-label small text-uppercase text-muted">Hourly Rate (RM)</label>
                                <asp:TextBox ID="txtRate" runat="server" TextMode="Number" step="0.01" min="1" max="10000" CssClass="form-control" placeholder="e.g. 50.00"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvRate" runat="server" ControlToValidate="txtRate"
                                    ErrorMessage="Hourly rate is required." CssClass="err-text" Display="Dynamic" ValidationGroup="saveGroup" />
                                <asp:RangeValidator ID="rvRate" runat="server" ControlToValidate="txtRate"
                                    MinimumValue="1" MaximumValue="10000" Type="Double"
                                    ErrorMessage="Enter RM 1 to RM 10,000." CssClass="err-text" Display="Dynamic" ValidationGroup="saveGroup" />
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
                                ValidationGroup="saveGroup" OnClientClick="return checkForm();" OnClick="btnSave_Click" />
                            <asp:Button ID="btnClear" runat="server" Text="Reset Form" CssClass="btn btn-outline-secondary ms-2 px-4"
                                OnClick="btnClear_Click" CausesValidation="false" />
                        </div>
                    </asp:Panel>
                </div>
            </div>

            <!-- Calculator -->
            <div class="card mb-5">
                <div class="card-header">Rental Rate and Charge Estimator</div>
                <div class="card-body p-4">
                    <asp:Panel ID="pnlCalc" runat="server" DefaultButton="btnCalc">
                        <div class="row g-3 align-items-end">
                            <div class="col-md-4">
                                <label class="form-label small text-uppercase text-muted">Select Facility</label>
                                <asp:DropDownList ID="ddlCalcFacility" runat="server" CssClass="form-select"></asp:DropDownList>
                                <asp:RequiredFieldValidator ID="rfvCalcFacility" runat="server" ControlToValidate="ddlCalcFacility"
                                    InitialValue="" ErrorMessage="Choose a facility." CssClass="err-text" Display="Dynamic" ValidationGroup="calcGroup" />
                            </div>

                            <div class="col-md-2">
                                <label class="form-label small text-uppercase text-muted">Hours (1 - 24)</label>
                                <asp:TextBox ID="txtHours" runat="server" TextMode="Number" min="1" max="24" CssClass="form-control" Text="2"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvHours" runat="server" ControlToValidate="txtHours"
                                    ErrorMessage="Required." CssClass="err-text" Display="Dynamic" ValidationGroup="calcGroup" />
                                <asp:RangeValidator ID="rvHours" runat="server" ControlToValidate="txtHours"
                                    MinimumValue="1" MaximumValue="24" Type="Integer"
                                    ErrorMessage="1 - 24 hrs only." CssClass="err-text" Display="Dynamic" ValidationGroup="calcGroup" />
                            </div>

                            <div class="col-md-3">
                                <label class="form-label small text-uppercase text-muted">Booking Category</label>
                                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select">
                                    <asp:ListItem Value="Public">Public (Standard Rate)</asp:ListItem>
                                    <asp:ListItem Value="Member">Student / Member (-15%)</asp:ListItem>
                                    <asp:ListItem Value="Tournament">Tournament (+20%)</asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <div class="col-md-3">
                                <div class="chk-box pb-2">
                                    <asp:CheckBox ID="chkPeak" runat="server" Text="Peak / Weekend (+10%)" />
                                </div>
                            </div>
                        </div>

                        <div class="mt-3 d-flex flex-wrap align-items-center gap-3">
                            <asp:Button ID="btnCalc" runat="server" Text="Calculate Estimate" CssClass="btn btn-primary"
                                ValidationGroup="calcGroup" OnClientClick="return checkCalc();" OnClick="btnCalc_Click" />
                            <span class="small text-muted">Note: Bookings of 4 hours or more get 5% bulk discount.</span>
                        </div>
                    </asp:Panel>

                    <asp:Panel ID="pnlResult" runat="server" Visible="false" CssClass="calc-box">
                        <div class="mb-2 fw-semibold">
                            <asp:Label ID="lblInfo" runat="server"></asp:Label>
                        </div>
                        <div class="calc-row">
                            <span>Base Charge</span>
                            <span><asp:Label ID="lblBase" runat="server"></asp:Label></span>
                        </div>
                        <div class="calc-row">
                            <span>Category Adjustment</span>
                            <span><asp:Label ID="lblAdj" runat="server"></asp:Label></span>
                        </div>
                        <div class="calc-row">
                            <span>Peak Hour / Weekend Surcharge</span>
                            <span><asp:Label ID="lblPeak" runat="server"></asp:Label></span>
                        </div>
                        <div class="calc-row">
                            <span>Bulk Discount (4 hrs or more)</span>
                            <span><asp:Label ID="lblBulk" runat="server"></asp:Label></span>
                        </div>
                        <div class="calc-total">
                            <span>Estimated Total</span>
                            <span><asp:Label ID="lblFinal" runat="server"></asp:Label></span>
                        </div>
                        <div class="mt-2 small text-muted">
                            <asp:Label ID="lblNote" runat="server"></asp:Label>
                        </div>
                    </asp:Panel>
                </div>
            </div>

            <!-- Search & Filter -->
            <div class="card mb-4">
                <div class="card-body p-4">
                    <asp:Panel ID="pnlSearch" runat="server" DefaultButton="btnSearch">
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
                                <asp:Button ID="btnAll" runat="server" Text="Show All" CssClass="btn btn-outline-secondary ms-2" OnClick="btnAll_Click" CausesValidation="false" />
                            </div>
                        </div>
                    </asp:Panel>
                </div>
            </div>

            <!-- Facility Table -->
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
                            <asp:BoundField DataField="Est8Hr" HeaderText="8h Est. (RM)" DataFormatString="{0:N2}" />
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class='status-badge status-<%# Eval("Status").ToString().ToLower() %>'><%# Eval("Status") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:Button ID="btnEdit" runat="server" Text="Edit" CommandName="EditRow"
                                        CommandArgument='<%# Eval("FacilityID") %>' CssClass="btn btn-outline-secondary btn-sm me-1" CausesValidation="false" />
                                    <asp:Button ID="btnDelete" runat="server" Text="Delete" CommandName="DeleteRow"
                                        CommandArgument='<%# Eval("FacilityID") %>' CssClass="btn btn-outline-danger btn-sm" CausesValidation="false"
                                        OnClientClick="return confirm('Delete this facility?');" />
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
        function checkForm() {
            var name = document.getElementById('<%= txtName.ClientID %>').value.trim();
            var zone = document.getElementById('<%= txtZone.ClientID %>').value.trim();
            var capText = document.getElementById('<%= txtCap.ClientID %>').value.trim();
            var rateText = document.getElementById('<%= txtRate.ClientID %>').value.trim();

            if (name.length > 0 && name.length < 3) {
                alert('Facility name must be at least 3 characters.');
                return false;
            }
            if (zone.length > 0 && zone.length < 3) {
                alert('Location zone must be at least 3 characters.');
                return false;
            }
            var cap = Number(capText);
            if (capText !== '' && (isNaN(cap) || cap < 1 || cap > 500)) {
                alert('Max capacity must be between 1 and 500.');
                return false;
            }
            var rate = Number(rateText);
            if (rateText !== '' && (isNaN(rate) || rate < 1 || rate > 10000)) {
                alert('Hourly rate must be between RM 1 and RM 10,000.');
                return false;
            }
            return true;
        }

        function checkCalc() {
            var hrsText = document.getElementById('<%= txtHours.ClientID %>').value.trim();
            var hrs = Number(hrsText);
            if (hrsText !== '' && (isNaN(hrs) || hrs < 1 || hrs > 24)) {
                alert('Hours must be between 1 and 24.');
                return false;
            }
            return true;
        }
    </script>
</body>
</html>
