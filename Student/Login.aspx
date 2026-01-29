<%@ Page Title="Student Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" 
    CodeBehind="Login.aspx.cs" Inherits="JobPortal.Student.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-6 col-lg-5">
                <!-- Error Message Display -->
                <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="mb-3">
                    <div class="alert alert-dismissible fade show" role="alert" id="alertMessage" runat="server">
                        <div class="d-flex align-items-center">
                            <div class="flex-shrink-0">
                                <i class="fas fa-exclamation-circle me-2"></i>
                            </div>
                            <div class="flex-grow-1">
                                <asp:Label ID="lblMessage" runat="server"></asp:Label>
                            </div>
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                    </div>
                </asp:Panel>
                
                <div class="card shadow-lg border-0">
                    <div class="card-header bg-primary text-white text-center py-4">
                        <h3 class="mb-0">
                            <i class="fas fa-user-graduate fa-2x me-2"></i>
                            Student Login
                        </h3>
                        <p class="mb-0 mt-2 opacity-75">Sign in to your account</p>
                    </div>
                    
                    <div class="card-body p-4 p-md-5">
                        <!-- Email Input -->
                        <div class="mb-4">
                            <label for="txtEmail" class="form-label fw-bold">
                                <i class="fas fa-envelope me-2 text-primary"></i>Email Address
                            </label>
                            <div class="input-group">
                                <span class="input-group-text bg-light">
                                    <i class="fas fa-at text-muted"></i>
                                </span>
                                <asp:TextBox ID="txtEmail" runat="server" 
                                    CssClass="form-control form-control-lg" 
                                    placeholder="Enter your email"
                                    TextMode="Email" required="true">
                                </asp:TextBox>
                            </div>
                            <div class="invalid-feedback d-block" id="emailError" style="display: none;">
                                Please enter a valid email address
                            </div>
                        </div>
                        
                        <!-- Password Input -->
                        <div class="mb-4">
                            <label for="txtPassword" class="form-label fw-bold">
                                <i class="fas fa-lock me-2 text-primary"></i>Password
                            </label>
                            <div class="input-group">
                                <span class="input-group-text bg-light">
                                    <i class="fas fa-key text-muted"></i>
                                </span>
                                <asp:TextBox ID="txtPassword" runat="server" 
                                    CssClass="form-control form-control-lg" 
                                    placeholder="Enter your password"
                                    TextMode="Password" required="true">
                                </asp:TextBox>
                                <button class="btn btn-outline-secondary" type="button" id="togglePassword">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </div>
                            <div class="invalid-feedback d-block" id="passwordError" style="display: none;">
                                Please enter your password
                            </div>
                        </div>
                        
                        <!-- Remember Me & Forgot Password -->
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <div class="form-check">
                                <asp:CheckBox ID="chkRemember" runat="server" 
                                    CssClass="form-check-input" />
                                <label class="form-check-label" for="chkRemember">
                                    Remember me
                                </label>
                            </div>
                            <div>
                                <a href="ForgotPassword.aspx" class="text-decoration-none text-primary">
                                    <i class="fas fa-key me-1"></i>Forgot Password?
                                </a>
                            </div>
                        </div>
                        
                        <!-- Login Button -->
                        <div class="d-grid gap-2 mb-4">
                            <asp:Button ID="btnLogin" runat="server" Text="Login" 
                                CssClass="btn btn-primary btn-lg py-3 fw-bold" 
                                OnClick="btnLogin_Click"
                                OnClientClick="return validateForm();" />
                        </div>
                        
                        <!-- Divider -->
                        <div class="text-center mb-4">
                            <hr class="my-4">
                            <span class="px-3 text-muted">New to Job Portal?</span>
                        </div>
                        
                        <!-- Register Button -->
                        <div class="d-grid gap-2 mb-4">
                            <a href="Register.aspx" class="btn btn-outline-primary btn-lg py-3">
                                <i class="fas fa-user-plus me-2"></i>Create Student Account
                            </a>
                        </div>
                    </div>
                    
                    <!-- Card Footer -->
                    <div class="card-footer bg-light text-center py-3">
                        <p class="mb-1">
                            <i class="fas fa-info-circle me-2 text-primary"></i>
                            Need help logging in?
                        </p>
                        <a href="mailto:support@jobportal.com" class="text-decoration-none">
                            <i class="fas fa-envelope me-1"></i>support@jobportal.com
                        </a>
                    </div>
                </div>
                
                <!-- Login Help -->
                <div class="mt-4 p-4 bg-light border rounded">
                    <h5 class="mb-3 text-center">
                        <i class="fas fa-question-circle text-primary me-2"></i>
                        Login Help
                    </h5>
                    <div class="accordion" id="loginHelpAccordion">
                        <div class="accordion-item">
                            <h2 class="accordion-header">
                                <button class="accordion-button collapsed" type="button" 
                                    data-bs-toggle="collapse" data-bs-target="#help1">
                                    <i class="fas fa-user-times me-2 text-danger"></i>
                                    Can't remember password?
                                </button>
                            </h2>
                            <div id="help1" class="accordion-collapse collapse" 
                                data-bs-parent="#loginHelpAccordion">
                                <div class="accordion-body">
                                    Click <strong>"Forgot Password"</strong> above to reset your password. 
                                    You'll receive an email with instructions.
                                </div>
                            </div>
                        </div>
                        <div class="accordion-item">
                            <h2 class="accordion-header">
                                <button class="accordion-button collapsed" type="button" 
                                    data-bs-toggle="collapse" data-bs-target="#help2">
                                    <i class="fas fa-user-clock me-2 text-warning"></i>
                                    Account not approved?
                                </button>
                            </h2>
                            <div id="help2" class="accordion-collapse collapse" 
                                data-bs-parent="#loginHelpAccordion">
                                <div class="accordion-body">
                                    New accounts require admin approval. Please wait 24-48 hours or 
                                    contact support if approval is delayed.
                                </div>
                            </div>
                        </div>
                        <div class="accordion-item">
                            <h2 class="accordion-header">
                                <button class="accordion-button collapsed" type="button" 
                                    data-bs-toggle="collapse" data-bs-target="#help3">
                                    <i class="fas fa-user-slash me-2 text-danger"></i>
                                    Account deactivated?
                                </button>
                            </h2>
                            <div id="help3" class="accordion-collapse collapse" 
                                data-bs-parent="#loginHelpAccordion">
                                <div class="accordion-body">
                                    If your account has been deactivated, please contact 
                                    <a href="mailto:support@jobportal.com">support@jobportal.com</a> 
                                    for assistance.
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="scripts" runat="server">
    <script>
        $(document).ready(function () {
            // Toggle password visibility
            $('#togglePassword').click(function () {
                var passwordInput = $('#<%= txtPassword.ClientID %>');
                var type = passwordInput.attr('type') === 'password' ? 'text' : 'password';
                passwordInput.attr('type', type);

                // Toggle eye icon
                $(this).find('i').toggleClass('fa-eye fa-eye-slash');
            });

            // Auto-focus on email field
            $('#<%= txtEmail.ClientID %>').focus();

            // Enter key triggers login
            $('#<%= txtPassword.ClientID %>').keypress(function (e) {
                if (e.which == 13) {
                    $('#<%= btnLogin.ClientID %>').click();
                    return false;
                }
            });

            // Clear error messages when user starts typing
            $('#<%= txtEmail.ClientID %>').on('input', function () {
                hideError('email');
            });
            
            $('#<%= txtPassword.ClientID %>').on('input', function () {
                hideError('password');
            });
            
            // Auto-hide alerts after 5 seconds
            setTimeout(function () {
                $('.alert').alert('close');
            }, 5000);
        });
        
        function validateForm() {
            var email = $('#<%= txtEmail.ClientID %>').val().trim();
            var password = $('#<%= txtPassword.ClientID %>').val().trim();
            var isValid = true;
            
            // Clear previous errors
            hideError('email');
            hideError('password');
            
            // Validate email
            if (!email) {
                showError('email', 'Please enter your email address');
                isValid = false;
            } else if (!isValidEmail(email)) {
                showError('email', 'Please enter a valid email address');
                isValid = false;
            }
            
            // Validate password
            if (!password) {
                showError('password', 'Please enter your password');
                isValid = false;
            }
            
            if (!isValid) {
                // Show error message at top
                showTopError('Please fill in all required fields correctly.');
            }
            
            return isValid;
        }
        
        function isValidEmail(email) {
            var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            return emailRegex.test(email);
        }
        
             .removeClass('is-invalid').removeClass('is-valid');
        }

        function showTopError(message) {
            // Create temporary error message
            var errorHtml = '<div class="alert alert-danger alert-dismissible fade show mb-3">' +
                '<div class="d-flex align-items-center">' +
                '<i class="fas fa-exclamation-circle me-2"></i>' +
                '<div>' + message + '</div>' +
                '<button type="button" class="btn-close ms-auto" data-bs-dismiss="alert"></button>' +
                '</div></div>';

            // Insert at top of card
            $('.card').before(errorHtml);

            // Auto-remove after 5 seconds
            setTimeout(function () {
                $('.alert').alert('close');
            }, 5000);
        }
    </script>
    
    <style>
        /* Error Styling */
        .is-invalid {
            border-color: #dc3545 !important;
            background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 12 12' width='12' height='12' fill='none' stroke='%23dc3545'%3e%3ccircle cx='6' cy='6' r='4.5'/%3e%3cpath stroke-linejoin='round' d='M5.8 3.6h.4L6 6.5z'/%3e%3ccircle cx='6' cy='8.2' r='.6' fill='%23dc3545' stroke='none'/%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right calc(0.375em + 0.1875rem) center;
            background-size: calc(0.75em + 0.375rem) calc(0.75em + 0.375rem);
        }
        
        .is-valid {
            border-color: #198754 !important;
            background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 8 8'%3e%3cpath fill='%23198754' d='M2.3 6.73L.6 4.53c-.4-1.04.46-1.4 1.1-.8l1.1 1.4 3.4-3.8c.6-.63 1.6-.27 1.2.7l-4 4.6c-.43.5-.8.4-1.1.1z'/%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right calc(0.375em + 0.1875rem) center;
            background-size: calc(0.75em + 0.375rem) calc(0.75em + 0.375rem);
        }
        
        .invalid-feedback {
            display: block !important;
            color: #dc3545;
            font-size: 0.875em;
            margin-top: 0.25rem;
        }
        
        /* Alert Styling */
        .alert {
            border-radius: 10px;
            border: none;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .alert-danger {
            background-color: #f8d7da;
            color: #721c24;
            border-left: 4px solid #dc3545;
        }
        
        .alert-success {
            background-color: #d1e7dd;
            color: #0f5132;
            border-left: 4px solid #198754;
        }
        
        .alert-warning {
            background-color: #fff3cd;
            color: #856404;
            border-left: 4px solid #ffc107;
        }
        
        .alert-info {
            background-color: #cff4fc;
            color: #055160;
            border-left: 4px solid #0dcaf0;
        }
        
        /* Form Styling */
        .card {
            border-radius: 15px;
            overflow: hidden;
        }
        
        .card-header {
            border-bottom: none;
        }
        
        .form-control-lg {
            padding: 0.75rem 1rem;
            border-radius: 8px;
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            transition: all 0.3s ease;
        }
        
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        
        /* Accordion Styling */
        .accordion-button:not(.collapsed) {
            background-color: rgba(13, 110, 253, 0.1);
            color: #0d6efd;
        }
        
        .accordion-button:focus {
            box-shadow: none;
            border-color: rgba(0,0,0,.125);
        }
    </style>
</asp:Content>