import React from 'react';
import { Navigate } from 'react-router-dom';
import { useAuth } from '../contexts/AuthContext';

const PrivateRoute = ({ children, allowedRoles }) => {
  const { isAuthenticated, user, isLoading } = useAuth();

  if (isLoading) {
    return (
      <div className="vh-100 d-flex justify-content-center align-items-center">
        <div className="spinner-border text-primary" role="status" />
      </div>
    );
  }

  if (!isAuthenticated || !user) {
    return <Navigate to="/login" replace />;
  }

  const toDashboard = () => {
    if (!user) return '/login';
    switch (user.role) {
      case 'Admin': return '/admin';
      case 'Manager': return '/manager';
      case 'Employee': return '/employee';
      default: return '/login';
    }
  };

  if (allowedRoles && !allowedRoles.includes(user.role)) {
    return (
      <div className="vh-100 d-flex justify-content-center align-items-center flex-column">
        <h3>Access Denied</h3>
        <p>You do not have permission to access this page.</p>
        <a href={toDashboard()} className="btn btn-primary">Return to Dashboard</a>
      </div>
    );
  }

  return children;
};

export default PrivateRoute;
