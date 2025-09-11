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
|-- /Utils
|     |-- JwtHelper.cs
|     |-- EmailHelper.cs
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
|-- appsettings.json
|-- appsettings.Development.json
|-- README.md
|-- .gitignore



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
|               |-- Button.tsx
|               |-- Modal.tsx
|               |-- InputField.tsx
|          |-- /admin
|               |-- AdminDashboard.tsx
|               |-- UserManagement.tsx
|               |-- ObjectiveManagement.tsx
|          |-- /manager
|               |-- ManagerDashboard.tsx
|               |-- TeamObjective.tsx
|               |-- ApprovalPage.tsx
|          |-- /employee
|               |-- EmployeeDashboard.tsx
|               |-- ProgressUpdate.tsx
|
|     |-- /contexts
|          |-- AuthContext.tsx       // Include any auth-related reusable logic here
|          |-- NotificationContext.tsx  // Include notification-related reusable logic here
|
|     |-- /pages
|          |-- LoginPage.tsx
|          |-- AdminPage.tsx
|          |-- ManagerPage.tsx
|          |-- EmployeePage.tsx
|
|     |-- /routes
|          |-- AppRoutes.tsx
|          |-- PrivateRoute.tsx
|
|     |-- /services
|          |-- authService.ts
|          |-- userService.ts
|          |-- objectiveService.ts
|          |-- progressService.ts
|          |-- notificationService.ts
|
|     |-- /types
|          |-- index.d.ts
|          |-- user.ts
|          |-- objective.ts
|          |-- keyResult.ts
|          |-- notification.ts
|          |-- progressUpdate.ts
|
|     |-- /utils
|          |-- validators.ts
|          |-- formatters.ts
|          |-- constants.ts
|          |-- apiClient.ts          // You can also include generic data-fetching helper functions here
|
|     |-- App.tsx
|     |-- index.tsx
|     |-- main.tsx
|     |-- setupTests.ts
|
|-- package.json
|-- tsconfig.json
|-- .eslintrc.json
|-- .prettierrc
|-- README.md



