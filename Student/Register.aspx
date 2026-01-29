<%@ Page Title="Student Registration" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="Register.aspx.cs" Inherits="JobPortal.Student.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-10">
                <div class="card shadow-lg border-0">
                    <div class="card-header bg-gradient-primary text-dark py-3">
                        <div class="d-flex align-items-center">
                            <i class="fas fa-user-graduate fa-2x me-3"></i>
                            <div>
                                <h4 class="mb-0">Student Registration</h4>
                                <p class="mb-0 opacity-75">Create your account to start applying for internships & jobs</p>
                            </div>
                        </div>
                    </div>
                    <div class="card-body p-4">
                        <!-- Progress Steps -->
                      <!-- Message Display -->
 <asp:Label ID="lblMessage" runat="server" CssClass="alert d-block" Visible="true"></asp:Label>

                        <!-- Personal Information -->
                        <h5 class="mb-3 border-bottom pb-2"><i class="fas fa-user-circle me-2"></i>Personal Information</h5>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Full Name <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtName" runat="server" CssClass="form-control"
                                    placeholder="Enter your full name" required></asp:TextBox>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Email Address <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"
                                    TextMode="Email" placeholder="example@domain.com" required></asp:TextBox>
                                <small class="form-text text-muted">We'll never share your email with anyone else.</small>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Password <span class="text-danger">*</span></label>
                                <div class="input-group">
                                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control"
                                        TextMode="Password" placeholder="Create strong password" required></asp:TextBox>
                                    <button class="btn btn-outline-secondary" type="button" id="togglePassword">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                </div>
                                <div class="password-strength mt-2">
                                    <div class="progress" style="height: 5px;">
                                        <div class="progress-bar" id="passwordStrength" role="progressbar" style="width: 0%"></div>
                                    </div>
                                    <small id="passwordHelp" class="form-text"></small>
                                </div>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Confirm Password <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control"
                                    TextMode="Password" placeholder="Confirm your password" required></asp:TextBox>
                                <asp:CompareValidator ID="cvPassword" runat="server"
                                    ControlToCompare="txtPassword" ControlToValidate="txtConfirmPassword"
                                    ErrorMessage="Passwords do not match!" ForeColor="Red" Display="Dynamic"></asp:CompareValidator>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Mobile Number <span class="text-danger">*</span></label>
                                <div class="input-group">
                                    <span class="input-group-text">+91</span>
                                    <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control"
                                        placeholder="9876543210" MaxLength="10" required></asp:TextBox>
                                </div>
                            </div>

                        </div>

                        <!-- Skills & Resume -->
                        <h5 class="mb-3 mt-4 border-bottom pb-2"><i class="fas fa-tools me-2"></i>Skills & Resume</h5>
                        <div class="row">
                            <div class="col-md-12 mb-3">
                                <label class="form-label">Skills <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtSkills" runat="server" CssClass="form-control"
                                    placeholder="Enter your skills separated by commas (e.g., C#, ASP.NET, SQL, JavaScript)"
                                    TextMode="MultiLine" Rows="3" required></asp:TextBox>
                                <small class="form-text text-muted">List your technical and soft skills.</small>
                            </div>
                        </div>



                        <!-- Education Information -->
                        <h5 class="mb-3 mt-4 border-bottom pb-2"><i class="fas fa-graduation-cap me-2"></i>Education Information</h5>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Highest Education <span class="text-danger">*</span></label>
                                <asp:DropDownList ID="ddlEducation" runat="server" CssClass="form-select" required>
                                    <asp:ListItem Value="" Selected="True">-- Select Education --</asp:ListItem>
                                    <asp:ListItem Value="High School">High School</asp:ListItem>
                                    <asp:ListItem Value="Diploma">Diploma</asp:ListItem>
                                    <asp:ListItem Value="Bachelor's Degree">Bachelor's Degree</asp:ListItem>
                                    <asp:ListItem Value="Master's Degree">Master's Degree</asp:ListItem>
                                    <asp:ListItem Value="PhD">PhD</asp:ListItem>
                                    <asp:ListItem Value="Other">Other</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">University/College <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtUniversity" runat="server" CssClass="form-control"
                                    placeholder="Enter university/college name" required></asp:TextBox>
                            </div>
                        </div>

                        <div class="row">
                          
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Graduation Year <span class="text-danger">*</span></label>
                                <asp:DropDownList ID="ddlGraduationYear" runat="server" CssClass="form-select" required>
                                </asp:DropDownList>
                            </div>
                        </div>




                        <div class="row">
                            <div class="col-md-12 mb-4">
                                <label class="form-label">Upload Resume <span class="text-danger">*</span></label>
                                <div class="border rounded p-3">
                                    <asp:FileUpload ID="fileResume" runat="server" CssClass="form-control" />
                                    <small class="form-text text-muted">Accepted formats: PDF, DOC, DOCX (Max size: 2MB)</small>
                                    <div class="mt-2">
                                        <asp:Label ID="lblResumeStatus" runat="server" CssClass="text-muted" Visible="false"></asp:Label>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Terms & Conditions -->
                        <div class="mb-4">
                            <div class="form-check">
                                <asp:CheckBox ID="chkTerms" runat="server" CssClass="form-check-input" required />
                                <label class="form-check-label" for="chkTerms">
                                    I agree to the <a href="#" data-bs-toggle="modal" data-bs-target="#termsModal">Terms and Conditions</a>
                                    and <a href="#" data-bs-toggle="modal" data-bs-target="#privacyModal">Privacy Policy</a>
                                </label>
                            </div>
                        </div>

                       

                        <!-- Submit Buttons -->
                        <div class="d-flex justify-content-between mt-4">
                            <a href="Login.aspx" class="btn btn-outline-secondary">
                                <i class="fas fa-arrow-left me-1"></i>Back to Login
                            </a>
                            <div>
                                <asp:Button ID="btnReset" runat="server" Text="Reset"
                                    CssClass="btn btn-secondary me-2" OnClick="btnReset_Click" CausesValidation="false" />
                                <asp:Button ID="btnRegister" runat="server" Text="Create Account"
                                    CssClass="btn btn-primary px-4" OnClick="btnRegister_Click" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Terms & Conditions Modal -->
    <div class="modal fade" id="termsModal" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Terms and Conditions</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <!-- Terms content -->
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="scripts" runat="server">
    <script>
        $(document).ready(function () {
            // Password strength indicator
            $('#<%= txtPassword.ClientID %>').on('keyup', function () {
                var password = $(this).val();
                var strength = 0;

                if (password.length >= 8) strength++;
                if (password.match(/[a-z]+/)) strength++;
                if (password.match(/[A-Z]+/)) strength++;
                if (password.match(/[0-9]+/)) strength++;
                if (password.match(/[!@#$%^&*(),.?":{}|<>]+/)) strength++;

                var $bar = $('#passwordStrength');
                var $help = $('#passwordHelp');

                switch (strength) {
                    case 0: case 1:
                        $bar.css('width', '20%').removeClass().addClass('progress-bar bg-danger');
                        $help.text('Very Weak').removeClass().addClass('text-danger');
                        break;
                    case 2:
                        $bar.css('width', '40%').removeClass().addClass('progress-bar bg-warning');
                        $help.text('Weak').removeClass().addClass('text-warning');
                        break;
                    case 3:
                        $bar.css('width', '60%').removeClass().addClass('progress-bar bg-info');
                        $help.text('Good').removeClass().addClass('text-info');
                        break;
                    case 4:
                        $bar.css('width', '80%').removeClass().addClass('progress-bar bg-primary');
                        $help.text('Strong').removeClass().addClass('text-primary');
                        break;
                    case 5:
                        $bar.css('width', '100%').removeClass().addClass('progress-bar bg-success');
                        $help.text('Very Strong').removeClass().addClass('text-success');
                        break;
                }
            });

            // Toggle password visibility
            $('#togglePassword').click(function () {
                var $password = $('#<%= txtPassword.ClientID %>');
                var type = $password.attr('type') === 'password' ? 'text' : 'password';
                $password.attr('type', type);
                $(this).find('i').toggleClass('fa-eye fa-eye-slash');
            });
        });
    </script>
</asp:Content>
