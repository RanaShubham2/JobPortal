<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" 
    CodeBehind="Default.aspx.cs" Inherits="JobPortal.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="hero-section bg-primary text-white py-5">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6">
                    <h1 class="display-4 fw-bold">Find Your Dream Internship or Job</h1>
                    <p class="lead">Connect with top companies and kickstart your career journey with our platform designed for students and freshers.</p>
                    <div class="mt-4">
                        <a href="Student/Register.aspx" class="btn btn-light btn-lg me-3">
                            <i class="fas fa-user-graduate me-2"></i>Register as Student
                        </a>
                        <a href="Company/CompanyRegister.aspx" class="btn btn-outline-light btn-lg">
                            <i class="fas fa-building me-2"></i>Register as Company
                        </a>
                    </div>
                </div>
                <div class="col-lg-6 text-center">
                    <img src="Images/hero-image.svg" alt="Career Growth" class="img-fluid" style="max-height: 400px;" />
                </div>
            </div>
        </div>
    </div>

    <!-- Features Section -->
    <div class="container my-5">
        <h2 class="text-center mb-5">How It Works</h2>
        <div class="row">
            <div class="col-md-4 mb-4">
                <div class="card text-center border-0 shadow h-100">
                    <div class="card-body">
                        <div class="feature-icon bg-primary rounded-circle p-3 mb-3 d-inline-block">
                            <i class="fas fa-user-plus fa-2x text-white"></i>
                        </div>
                        <h4 class="card-title">1. Create Profile</h4>
                        <p class="card-text">Students can register and create their profile with skills, education, and upload resume.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4 mb-4">
                <div class="card text-center border-0 shadow h-100">
                    <div class="card-body">
                        <div class="feature-icon bg-success rounded-circle p-3 mb-3 d-inline-block">
                            <i class="fas fa-search fa-2x text-white"></i>
                        </div>
                        <h4 class="card-title">2. Search & Apply</h4>
                        <p class="card-text">Browse through internships and jobs posted by companies. Apply with one click.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4 mb-4">
                <div class="card text-center border-0 shadow h-100">
                    <div class="card-body">
                        <div class="feature-icon bg-warning rounded-circle p-3 mb-3 d-inline-block">
                            <i class="fas fa-handshake fa-2x text-white"></i>
                        </div>
                        <h4 class="card-title">3. Get Hired</h4>
                        <p class="card-text">Companies can view applicants, shortlist candidates, and complete the hiring process.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Stats Section -->
    <div class="bg-light py-5">
        <div class="container">
            <div class="row text-center">
                <div class="col-md-3">
                    <h3 class="text-primary fw-bold">500+</h3>
                    <p>Companies Registered</p>
                </div>
                <div class="col-md-3">
                    <h3 class="text-success fw-bold">10,000+</h3>
                    <p>Students Placed</p>
                </div>
                <div class="col-md-3">
                    <h3 class="text-warning fw-bold">5,000+</h3>
                    <p>Jobs Posted</p>
                </div>
                <div class="col-md-3">
                    <h3 class="text-danger fw-bold">95%</h3>
                    <p>Satisfaction Rate</p>
                </div>
            </div>
        </div>
    </div>
</asp:Content>