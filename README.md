Flow:
User Login / Registration
   │
   ├─ Admin
   │    ├─ User Management
   │    │    ├─ Add New User (Employee/Manager)
   │    │    │    ├─ Enter Name, Email, Role, Department
   │    │    │    └─ Send invitation/set password
   │    │    ├─ Edit User Details
   │    │    └─ Remove User
   │    │
   │    ├─ Dashboard
   │    │    ├─ View all organization Objectives
   │    │    ├─ Progress % for each Objective
   │    │    ├─ Status indicators (Not Started / In Progress / At Risk / Completed / Overdue)
   │    │    └─ Filter by team/department
   │    │
   │    ├─ Manage Objectives
   │    │    ├─ Create Objective
   │    │    │    ├─ Title, Description
   │    │    │    ├─ Start Date / End Date
   │    │    │    └─ Assign to Department/Team
   │    │    ├─ Add Key Results
   │    │    │    ├─ Title
   │    │    │    ├─ Target Type (Number/Percentage)
   │    │    │    ├─ Target Value
   │    │    │    └─ Default Current Value = 0
   │    │    └─ Edit / Delete Objectives & Key Results
   │    │
   │    ├─ Assign Objectives to Manager
   │    │    └─ Select Manager and assign objective
   │    │
   │    └─ Reports & Analytics
   │         ├─ Org-wide performance summary
   │         ├─ Overdue / Completed / At Risk Objectives
   │         └─ Export Reports (CSV / PDF)
   │
   ├─ Manager
   │    ├─ Dashboard
   │    │    ├─ View team Objectives
   │    │    ├─ Progress % per Key Result
   │    │    └─ Color-coded status indicators
   │    │
   │    ├─ Team Objective Management
   │    │    ├─ Create Team Objective
   │    │    ├─ Edit Team Objective
   │    │    ├─ Assign Key Results to Employees
   │    │    └─ Set Start / End Dates
   │    │
   │    ├─ Progress Tracking
   │    │    ├─ View employee updates
   │    │    ├─ Approve/Reject updates
   │    │    ├─ Update Key Results if owner
   │    │    └─ Add comments/guidance
   │    │
   │    └─ Reports
   │         ├─ Team performance summary
   │         ├─ Filter by employee or KR status
   │         └─ Export team reports
   │
   └─ Employee
        ├─ Dashboard
        │    ├─ View assigned Objectives
        │    ├─ Progress bars for Key Results
        │    └─ Status indicators (In Progress / At Risk / Overdue)
        │
        ├─ My Objectives
        │    ├─ View Objective details (Title, Description, Timeline)
        │    ├─ View assigned Key Results (Target vs Current)
        │    └─ See comments/blockers
        │
        ├─ Update Progress
        │    ├─ Enter Current Value (numeric)
        │    └─ Add comments / blockers
        │
        └─ Comments / Feedback
             └─ Submit notes for manager review

Backend File Structure:
/OKRManagementSystem
|-- /Controllers
|     |-- AdminController.cs
|     |-- ManagerController.cs
|     |-- EmployeeController.cs
|     |-- AuthController.cs
|     |-- NotificationController.cs
|
|-- /Services
|     |-- Interfaces
|          |-- IAdminService.cs
|          |-- IManagerService.cs
|          |-- IEmployeeService.cs
|          |-- IAuthService.cs
|          |-- INotificationService.cs
|     |-- AdminService.cs
|     |-- ManagerService.cs
|     |-- EmployeeService.cs
|     |-- AuthService.cs
|     |-- NotificationService.cs
|
|-- /Models
|     |-- User.cs
|     |-- Role.cs
|     |-- Objective.cs
|     |-- KeyResult.cs
|     |-- ProgressUpdate.cs
|     |-- Notification.cs
|     |-- Comment.cs
|
|-- /Data
|     |-- ApplicationDbContext.cs
|     |-- Migrations/
|
|-- /DTOs
|     |-- UserDTO.cs
|     |-- ObjectiveDTO.cs
|     |-- KeyResultDTO.cs
|     |-- ProgressUpdateDTO.cs
|     |-- NotificationDTO.cs
|
|-- /Repositories
|     |-- Interfaces
|          |-- IUserRepository.cs
|          |-- IObjectiveRepository.cs
|          |-- IKeyResultRepository.cs
|          |-- IProgressUpdateRepository.cs
|          |-- INotificationRepository.cs
|     |-- UserRepository.cs
|     |-- ObjectiveRepository.cs
|     |-- KeyResultRepository.cs
|     |-- ProgressUpdateRepository.cs
|     |-- NotificationRepository.cs
|
|-- /Helpers
|     |-- JwtHelper.cs
|     |-- EmailHelper.cs
|     |-- NotificationHelper.cs
|
|-- /Configurations
|     |-- RoleConfiguration.cs
|     |-- JwtConfiguration.cs
|
|-- /Middleware
|     |-- ErrorHandlingMiddleware.cs
|     |-- AuthenticationMiddleware.cs
|
|-- /Properties
|     |-- launchSettings.json
|
|-- /wwwroot
|     |-- (Static files if any)
|
|-- OKRManagementSystem.csproj
|-- Program.cs


Frontend File Structure:
/okr-management-frontend
|-- /public
|     |-- index.html
|     |-- favicon.ico
|     |-- /images
|
|-- /src
|     |-- /assets
|          |-- /images
|          |-- /fonts
|          |-- /styles
|
|     |-- /components
|          |-- /common
|               |-- Button.jsx
|               |-- Modal.jsx
|               |-- InputField.jsx
|          |-- /admin
|               |-- AdminDashboard.jsx
|               |-- UserManagement.jsx
|               |-- ObjectiveManagement.jsx
|          |-- /manager
|               |-- ManagerDashboard.jsx
|               |-- TeamObjective.jsx
|               |-- ApprovalPage.jsx
|          |-- /employee
|               |-- EmployeeDashboard.jsx
|               |-- ProgressUpdate.jsx
|
|     |-- /contexts
|          |-- AuthContext.jsx
|          |-- NotificationContext.jsx
|
|     |-- /hooks
|          |-- useAuth.js
|          |-- useFetch.js
|          |-- useNotification.js
|
|     |-- /pages
|          |-- LoginPage.jsx
|          |-- AdminPage.jsx
|          |-- ManagerPage.jsx
|          |-- EmployeePage.jsx
|
|     |-- /routes
|          |-- AppRoutes.jsx
|          |-- PrivateRoute.jsx
|
|     |-- /services
|          |-- authService.js
|          |-- userService.js
|          |-- objectiveService.js
|          |-- progressService.js
|          |-- notificationService.js
|
|     |-- /utils
|          |-- validators.js
|          |-- formatters.js
|          |-- constants.js
|
|     |-- App.jsx
|     |-- index.jsx
|     |-- main.jsx
|     |-- setupTests.js
|
|-- package.json
|-- .gitignore
|-- README.md


