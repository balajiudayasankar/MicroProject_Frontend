import React from 'react';
import { Routes, Route, Navigate } from 'react-router-dom';
import PrivateRoute from './PrivateRoute';
import LoginPage from '../pages/LoginPage';
import AdminPage from '../pages/AdminPage';
import ManagerPage from '../pages/ManagerPage';
import EmployeePage from '../pages/EmployeePage';
import { useAuth } from '../contexts/AuthContext';

const AppRoutes = () => {
  const { user, isAuthenticated, isLoading } = useAuth();

  if (isLoading) {
    return (
      <div className="vh-100 d-flex justify-content-center align-items-center">
        <div className="spinner-border text-primary" role="status" />
      </div>
    );
  }

  const getDefaultRedirect = () => {
    if (!isAuthenticated || !user) return '/login';

    switch (user.role) {
      case 'Admin':
        return '/admin';
      case 'Manager':
        return '/manager';
      case 'Employee':
        return '/employee';
      default:
        return '/login';
    }
  };

  return (
    <Routes>
      {/* Redirect authenticated users away from login page */}
      <Route
        path="/login"
        element={
          isAuthenticated && user ? (
            <Navigate to={getDefaultRedirect()} replace />
          ) : (
            <LoginPage />
          )
        }
      />

      <Route
        path="/admin"
        element={
          <PrivateRoute allowedRoles={['Admin']}>
            <AdminPage />
          </PrivateRoute>
        }
      />

      <Route
        path="/manager"
        element={
          <PrivateRoute allowedRoles={['Manager']}>
            <ManagerPage />
          </PrivateRoute>
        }
      />

      <Route
        path="/employee"
        element={
          <PrivateRoute allowedRoles={['Employee']}>
            <EmployeePage />
          </PrivateRoute>
        }
      />

      <Route path="/" element={<Navigate to={getDefaultRedirect()} replace />} />
      <Route path="*" element={<Navigate to={getDefaultRedirect()} replace />} />
    </Routes>
  );
};

export default AppRoutes;
