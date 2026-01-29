<%@ Page Title="Student Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" 
    CodeBehind="Dashboard.aspx.cs" Inherits="JobPortal.Student.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid px-4">
        <!-- Page Heading -->
        <div class="d-sm-flex align-items-center justify-content-between mb-4">
            <h1 class="h3 mb-0 text-gray-800">
                <i class="fas fa-tachometer-alt me-2 text-primary"></i>Dashboard
            </h1>
            <div class="d-flex">
                <a href="SearchJobs.aspx" class="btn btn-primary btn-sm me-2">
                    <i class="fas fa-search me-1"></i>Search Jobs
                </a>
                <a href="Profile.aspx" class="btn btn-outline-primary btn-sm">
                    <i class="fas fa-user-edit me-1"></i>Edit Profile
                </a>
            </div>
        </div>
        
        <!-- Welcome Card -->
        <div class="row mb-4">
            <div class="col-12">
                <div class="card border-left-primary shadow h-100 py-2">
                    <div class="card-body">
                        <div class="row no-gutters align-items-center">
                            <div class="col mr-2">
                                <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">
                                    Welcome Back!</div>
                                <div class="h5 mb-0 font-weight-bold text-gray-800">
                                    <asp:Label ID="lblWelcome" runat="server" Text="Student Name"></asp:Label>
                                </div>
                                <div class="mt-2">
                                    <span class="badge bg-success me-2">
                                        <i class="fas fa-envelope me-1"></i>
                                        <asp:Label ID="lblEmail" runat="server"></asp:Label>
                                    </span>
                                    <span class="badge bg-info">
                                        <i class="fas fa-calendar me-1"></i>
                                        Member Since: <asp:Label ID="lblMemberSince" runat="server"></asp:Label>
                                    </span>
                                </div>
                            </div>
                            <div class="col-auto">
                                <asp:Image ID="imgProfile" runat="server" CssClass="rounded-circle border" 
                                    Width="80" Height="80" ImageUrl="~/Images/default-avatar.png" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Stats Cards -->
        <div class="row">
            <!-- Total Applications Card -->
            <div class="col-xl-3 col-md-6 mb-4">
                <div class="card border-left-primary shadow h-100 py-2">
                    <div class="card-body">
                        <div class="row no-gutters align-items-center">
                            <div class="col mr-2">
                                <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">
                                    Total Applications</div>
                                <div class="h5 mb-0 font-weight-bold text-gray-800">
                                    <asp:Label ID="lblTotalApplications" runat="server" Text="0"></asp:Label>
                                </div>
                                <div class="mt-2 mb-0 text-muted text-xs">
                                    <span class="text-success mr-2">
                                        <i class="fas fa-arrow-up"></i> Applied for jobs
                                    </span>
                                </div>
                            </div>
                            <div class="col-auto">
                                <i class="fas fa-file-alt fa-2x text-gray-300"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Shortlisted Applications Card -->
            <div class="col-xl-3 col-md-6 mb-4">
                <div class="card border-left-success shadow h-100 py-2">
                    <div class="card-body">
                        <div class="row no-gutters align-items-center">
                            <div class="col mr-2">
                                <div class="text-xs font-weight-bold text-success text-uppercase mb-1">
                                    Shortlisted</div>
                                <div class="h5 mb-0 font-weight-bold text-gray-800">
                                    <asp:Label ID="lblShortlisted" runat="server" Text="0"></asp:Label>
                                </div>
                                <div class="mt-2 mb-0 text-muted text-xs">
                                    <span class="text-success mr-2">
                                        <i class="fas fa-check-circle"></i> Positive responses
                                    </span>
                                </div>
                            </div>
                            <div class="col-auto">
                                <i class="fas fa-check-circle fa-2x text-gray-300"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Pending Applications Card -->
            <div class="col-xl-3 col-md-6 mb-4">
                <div class="card border-left-warning shadow h-100 py-2">
                    <div class="card-body">
                        <div class="row no-gutters align-items-center">
                            <div class="col mr-2">
                                <div class="text-xs font-weight-bold text-warning text-uppercase mb-1">
                                    Pending Review</div>
                                <div class="h5 mb-0 font-weight-bold text-gray-800">
                                    <asp:Label ID="lblPending" runat="server" Text="0"></asp:Label>
                                </div>
                                <div class="mt-2 mb-0 text-muted text-xs">
                                    <span class="text-warning mr-2">
                                        <i class="fas fa-clock"></i> Under review
                                    </span>
                                </div>
                            </div>
                            <div class="col-auto">
                                <i class="fas fa-clock fa-2x text-gray-300"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Available Jobs Card -->
            <div class="col-xl-3 col-md-6 mb-4">
                <div class="card border-left-info shadow h-100 py-2">
                    <div class="card-body">
                        <div class="row no-gutters align-items-center">
                            <div class="col mr-2">
                                <div class="text-xs font-weight-bold text-info text-uppercase mb-1">
                                    Available Jobs</div>
                                <div class="h5 mb-0 font-weight-bold text-gray-800">
                                    <asp:Label ID="lblAvailableJobs" runat="server" Text="0"></asp:Label>
                                </div>
                                <div class="mt-2 mb-0 text-muted text-xs">
                                    <span class="text-info mr-2">
                                        <i class="fas fa-briefcase"></i> New opportunities
                                    </span>
                                </div>
                            </div>
                            <div class="col-auto">
                                <i class="fas fa-briefcase fa-2x text-gray-300"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Content Row -->
        <div class="row">
            <!-- Recent Applications -->
            <div class="col-xl-8 col-lg-7">
                <div class="card shadow mb-4">
                    <div class="card-header py-3 d-flex flex-row align-items-center justify-content-between">
                        <h6 class="m-0 font-weight-bold text-primary">
                            <i class="fas fa-history me-2"></i>Recent Applications
                        </h6>
                        <a href="MyApplications.aspx" class="btn btn-sm btn-primary">View All</a>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <asp:GridView ID="gvRecentApplications" runat="server" AutoGenerateColumns="false"
                                CssClass="table table-bordered table-hover" GridLines="None" 
                                EmptyDataText="No recent applications" ShowHeader="true"
                                OnRowDataBound="gvRecentApplications_RowDataBound">
                                <Columns>
                                    <asp:TemplateField HeaderText="Job Title">
                                        <ItemTemplate>
                                            <div class="font-weight-bold">
                                                <a href='JobDetails.aspx?JobID=<%# Eval("JobID") %>' class="text-decoration-none">
                                                    <%# Eval("Title") %>
                                                </a>
                                            </div>
                                            <small class="text-muted">
                                                <i class="fas fa-building me-1"></i>
                                                <%# Eval("CompanyName") %>
                                            </small>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    
                                    <asp:TemplateField HeaderText="Applied On">
                                        <ItemTemplate>
                                            <div class="font-weight-bold">
                                                <%# FormatDate(Eval("AppliedDate")) %>
                                            </div>
                                            <small class="text-muted">
                                                <%# FormatTimeAgo(Eval("AppliedDate")) %>
                                            </small>
                                        </ItemTemplate>
                                        <ItemStyle Width="150px" />
                                    </asp:TemplateField>
                                    
                                    <asp:TemplateField HeaderText="Status">
                                        <ItemTemplate>
                                            <span class="badge" id="statusBadge" runat="server">
                                                <%# Eval("Status") %>
                                            </span>
                                        </ItemTemplate>
                                        <ItemStyle Width="120px" />
                                    </asp:TemplateField>
                                    
                                    <asp:TemplateField HeaderText="Action">
                                        <ItemTemplate>
                                            <a href='JobDetails.aspx?JobID=<%# Eval("JobID") %>' 
                                               class="btn btn-sm btn-outline-primary">
                                                <i class="fas fa-eye"></i>
                                            </a>
                                            <asp:LinkButton ID="btnWithdraw" runat="server" 
                                                CssClass="btn btn-sm btn-outline-danger"
                                                CommandArgument='<%# Eval("ApplicationID") + "|" + Eval("JobID") %>'
                                                OnClick="btnWithdraw_Click"
                                                OnClientClick="return confirm('Are you sure you want to withdraw this application?');">
                                                <i class="fas fa-times"></i>
                                            </asp:LinkButton>
                                        </ItemTemplate>
                                        <ItemStyle Width="100px" />
                                    </asp:TemplateField>
                                </Columns>
                                <EmptyDataRowStyle CssClass="text-center py-4" />
                            </asp:GridView>
                        </div>
                    </div>
                </div>
                
                <!-- Recommended Jobs -->
                <div class="card shadow mb-4">
                    <div class="card-header py-3">
                        <h6 class="m-0 font-weight-bold text-primary">
                            <i class="fas fa-star me-2"></i>Recommended For You
                        </h6>
                    </div>
                    <div class="card-body">
                        <asp:Repeater ID="rptRecommendedJobs" runat="server" 
                            OnItemCommand="rptRecommendedJobs_ItemCommand">
                            <ItemTemplate>
                                <div class="job-item mb-3 p-3 border rounded hover-shadow">
                                    <div class="row align-items-center">
                                        <div class="col-md-8">
                                            <h5 class="mb-1">
                                                <a href='JobDetails.aspx?JobID=<%# Eval("JobID") %>' class="text-decoration-none">
                                                    <%# Eval("Title") %>
                                                </a>
                                            </h5>
                                            <p class="mb-1 text-muted">
                                                <i class="fas fa-building me-2"></i>
                                                <%# Eval("CompanyName") %>
                                                <span class="mx-2">•</span>
                                                <i class="fas fa-map-marker-alt me-2"></i>
                                                <%# Eval("Location") %>
                                            </p>
                                            <div class="mb-2">
                                                <span class="badge bg-primary me-1">
                                                    <i class="fas fa-briefcase me-1"></i>
                                                    <%# Eval("JobType") %>
                                                </span>
                                                <span class="badge bg-success me-1">
                                                    <i class="fas fa-money-bill-wave me-1"></i>
                                                    <%# Eval("Salary") %>
                                                </span>
                                                <span class="badge bg-info">
                                                    <i class="fas fa-clock me-1"></i>
                                                    Apply before <%# FormatDate(Eval("LastDate")) %>
                                                </span>
                                            </div>
                                        </div>
                                        <div class="col-md-4 text-end">
                                            <asp:LinkButton ID="btnQuickApply" runat="server" 
                                                CommandName="Apply" 
                                                CommandArgument='<%# Eval("JobID") %>'
                                                CssClass="btn btn-primary me-2">
                                                <i class="fas fa-paper-plane me-1"></i>Quick Apply
                                            </asp:LinkButton>
                                            <a href='JobDetails.aspx?JobID=<%# Eval("JobID") %>' 
                                               class="btn btn-outline-primary">
                                                <i class="fas fa-info-circle me-1"></i>Details
                                            </a>
                                        </div>
                                    </div>
                                </div>
                            </ItemTemplate>
                            <FooterTemplate>
                                <asp:Label ID="lblNoJobs" runat="server" 
                                    Visible='<%# rptRecommendedJobs.Items.Count == 0 %>'
                                    CssClass="text-center d-block py-3 text-muted">
                                    <i class="fas fa-search fa-2x mb-2"></i><br>
                                    No recommended jobs found. Try updating your skills!
                                </asp:Label>
                            </FooterTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </div>

            <!-- Right Column -->
            <div class="col-xl-4 col-lg-5">
                <!-- Quick Actions -->
                <div class="card shadow mb-4">
                    <div class="card-header py-3">
                        <h6 class="m-0 font-weight-bold text-primary">
                            <i class="fas fa-bolt me-2"></i>Quick Actions
                        </h6>
                    </div>
                    <div class="card-body">
                        <div class="d-grid gap-2">
                            <a href="SearchJobs.aspx" class="btn btn-primary btn-block text-start py-3">
                                <i class="fas fa-search me-2"></i>Search Jobs
                            </a>
                            <a href="Profile.aspx" class="btn btn-outline-primary btn-block text-start py-3">
                                <i class="fas fa-user-edit me-2"></i>Update Profile
                            </a>
                            <a href="MyApplications.aspx" class="btn btn-outline-primary btn-block text-start py-3">
                                <i class="fas fa-file-alt me-2"></i>My Applications
                            </a>
                            <a href="ChangePassword.aspx" class="btn btn-outline-secondary btn-block text-start py-3">
                                <i class="fas fa-key me-2"></i>Change Password
                            </a>
                            <asp:LinkButton ID="btnLogout" runat="server" 
                                CssClass="btn btn-outline-danger btn-block text-start py-3"
                                OnClick="btnLogout_Click">
                                <i class="fas fa-sign-out-alt me-2"></i>Logout
                            </asp:LinkButton>
                        </div>
                    </div>
                </div>

                <!-- Profile Completion -->
                <div class="card shadow mb-4">
                    <div class="card-header py-3">
                        <h6 class="m-0 font-weight-bold text-primary">
                            <i class="fas fa-chart-line me-2"></i>Profile Strength
                        </h6>
                    </div>
                    <div class="card-body">
                        <h4 class="small font-weight-bold">
                            Profile Completion 
                            <span class="float-right">
                                <asp:Label ID="lblProfilePercentage" runat="server" Text="0%"></asp:Label>
                            </span>
                        </h4>
                        <div class="progress mb-4">
                            <div id="profileProgress" class="progress-bar" role="progressbar" 
                                style="width: 0%" aria-valuenow="0" aria-valuemin="0" aria-valuemax="100"></div>
                        </div>
                        
                        <div class="row">
                            <div class="col-6 mb-3">
                                <div class="text-center p-2 border rounded">
                                    <i id="basicInfoIcon" class="fas fa-user fa-2x mb-2 text-success"></i>
                                    <p class="mb-0 small">Basic Info</p>
                                </div>
                            </div>
                            <div class="col-6 mb-3">
                                <div class="text-center p-2 border rounded">
                                    <i id="educationIcon" class="fas fa-graduation-cap fa-2x mb-2 text-muted"></i>
                                    <p class="mb-0 small">Education</p>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="text-center p-2 border rounded">
                                    <i id="skillsIcon" class="fas fa-tools fa-2x mb-2 text-muted"></i>
                                    <p class="mb-0 small">Skills</p>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="text-center p-2 border rounded">
                                    <i id="resumeIcon" class="fas fa-file-alt fa-2x mb-2 text-muted"></i>
                                    <p class="mb-0 small">Resume</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Upcoming Deadlines -->
                <div class="card shadow">
                    <div class="card-header py-3">
                        <h6 class="m-0 font-weight-bold text-primary">
                            <i class="fas fa-calendar-times me-2"></i>Upcoming Deadlines
                        </h6>
                    </div>
                    <div class="card-body">
                        <asp:Repeater ID="rptDeadlines" runat="server">
                            <ItemTemplate>
                                <div class="deadline-item mb-3 pb-3 border-bottom">
                                    <div class="d-flex justify-content-between align-items-start">
                                        <div>
                                            <h6 class="mb-1"><%# Eval("Title") %></h6>
                                            <p class="mb-1 text-muted small">
                                                <i class="fas fa-building me-1"></i>
                                                <%# Eval("CompanyName") %>
                                            </p>
                                        </div>
                                        <div class="text-end">
                                            <span class="badge bg-danger">
                                                <%# FormatDaysLeft(Eval("LastDate")) %>
                                            </span>
                                        </div>
                                    </div>
                                    <div class="text-end">
                                        <a href='JobDetails.aspx?JobID=<%# Eval("JobID") %>' 
                                           class="btn btn-sm btn-outline-primary mt-2">
                                            Apply Now
                                        </a>
                                    </div>
                                </div>
                            </ItemTemplate>
                            <FooterTemplate>
                                <asp:Label ID="lblNoDeadlines" runat="server" 
                                    Visible='<%# rptDeadlines.Items.Count == 0 %>'
                                    CssClass="text-center d-block py-3 text-muted">
                                    <i class="fas fa-calendar-check fa-2x mb-2"></i><br>
                                    No upcoming deadlines
                                </asp:Label>
                            </FooterTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="scripts" runat="server">
    <script>
        $(document).ready(function () {
            // Update profile progress bar
            var percentage = <%= GetProfilePercentage() %>;
            $('#profileProgress').css('width', percentage + '%');

            // Update profile strength icons
            if (percentage >= 25) {
                $('#basicInfoIcon').removeClass('text-muted').addClass('text-success');
            }
            if (percentage >= 50) {
                $('#educationIcon').removeClass('text-muted').addClass('text-success');
            }
            if (percentage >= 75) {
                $('#skillsIcon').removeClass('text-muted').addClass('text-success');
            }
            if (percentage >= 90) {
                $('#resumeIcon').removeClass('text-muted').addClass('text-success');
            }

            // Add hover effect to job items
            $('.job-item').hover(
                function () {
                    $(this).addClass('shadow-sm');
                },
                function () {
                    $(this).removeClass('shadow-sm');
                }
            );

            // Auto-refresh dashboard every 30 seconds
            setInterval(function () {
                $.ajax({
                    url: 'Dashboard.aspx/RefreshStats',
                    type: 'POST',
                    contentType: 'application/json; charset=utf-8',
                    dataType: 'json',
                    success: function (data) {
                        if (data && data.d) {
                            // Update stats if needed
                        }
                    }
                });
            }, 30000);
        });

        // Confirm withdrawal
        function confirmWithdraw(applicationId) {
            return confirm('Are you sure you want to withdraw this application? This action cannot be undone.');
        }
    </script>
    
    <style>
        .hover-shadow:hover {
            box-shadow: 0 .5rem 1rem rgba(0,0,0,.15)!important;
            transition: all 0.3s ease;
        }
        
        .border-left-primary {
            border-left: .25rem solid #4e73df!important;
        }
        
        .border-left-success {
            border-left: .25rem solid #1cc88a!important;
        }
        
        .border-left-info {
            border-left: .25rem solid #36b9cc!important;
        }
        
        .border-left-warning {
            border-left: .25rem solid #f6c23e!important;
        }
        
        .card {
            border-radius: 10px;
            border: none;
        }
        
        .card-header {
            border-top-left-radius: 10px !important;
            border-top-right-radius: 10px !important;
            background-color: #f8f9fc;
            border-bottom: 1px solid #e3e6f0;
        }
        
        .progress {
            height: 1rem;
            border-radius: 10px;
        }
        
        .progress-bar {
            background-color: #4e73df;
            border-radius: 10px;
        }
        
        .badge {
            padding: 0.5em 0.8em;
            font-weight: 500;
        }
        
        .table th {
            border-top: none;
            font-weight: 600;
            color: #4e73df;
        }
        
        .deadline-item:last-child {
            border-bottom: none !important;
            margin-bottom: 0 !important;
            padding-bottom: 0 !important;
        }
        
        .btn-block {
            text-align: left;
            padding-left: 1.5rem;
        }
        
        .btn-block i {
            width: 20px;
        }
    </style>
</asp:Content>