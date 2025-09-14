import React, { useState } from 'react';
import { useAuth } from '../../contexts/AuthContext';
import { useNotifications } from '../../contexts/NotificationContext';
import ProgressUpdate from './ProgressUpdate';
import { Nav, Button, Badge } from 'react-bootstrap';
import { GraphUp , Bell, BoxArrowRight, Person, Bullseye, ArrowClockwise } from 'react-bootstrap-icons';

const EmployeeDashboard = () => {
  const { user, logout } = useAuth();
  const { notifications } = useNotifications();
  const [activeTab, setActiveTab] = useState('keyresults');
  const [refreshKey, setRefreshKey] = useState(0);

  const unreadCount = notifications.filter(n => !n.isRead).length;
  const handleRefresh = () => {
    setRefreshKey(prev => prev + 1);
  };

  return (
    <div className="container-fluid p-3">
      <div className="d-flex justify-content-between align-items-center mb-4">
        <div className="d-flex align-items-center">
          <Person size={32} className="text-primary me-3" />
          <div>
            <h2 className="mb-1">Employee Dashboard</h2>
            <p className="text-muted mb-0">Welcome back, {user?.fullName}</p>
          </div>
        </div>
        <div className="d-flex gap-2">
          <Button variant="outline-primary" onClick={handleRefresh} size="sm">
            <ArrowClockwise className="me-2" />
            Refresh
          </Button>
          <Button variant="outline-secondary" onClick={logout}>
            <BoxArrowRight className="me-2" />
            Logout
          </Button>
        </div>
      </div>

      {/* Statistics Cards */}
      <div className="row mb-4">
        <div className="col-md-4">
          <div className="card bg-primary text-white">
            <div className="card-body">
              <div className="d-flex justify-content-between">
                <div>
                  <h6 className="card-title">My Key Results</h6>
                  <h4>Active Tasks</h4>
                </div>
                <Bullseye size={40} />
              </div>
            </div>
          </div>
        </div>
        <div className="col-md-4">
          <div className="card bg-success text-white">
            <div className="card-body">
              <div className="d-flex justify-content-between">
                <div>
                  <h6 className="card-title">Progress Updates</h6>
                  <h4>Track Progress</h4>
                </div>
                <GraphUp  size={40} />
              </div>
            </div>
          </div>
        </div>
        <div className="col-md-4">
          <div className="card bg-info text-white">
            <div className="card-body">
              <div className="d-flex justify-content-between">
                <div>
                  <h6 className="card-title">Notifications</h6>
                  <h4>{unreadCount} Unread</h4>
                </div>
                <Bell size={40} />
              </div>
            </div>
          </div>
        </div>
      </div>

      <Nav fill variant="pills" activeKey={activeTab} onSelect={(k) => setActiveTab(k)} className="mb-4">
        <Nav.Item>
          <Nav.Link eventKey="keyresults" className="d-flex align-items-center">
            <Bullseye size={24} className="me-2" />
            My Key Results
          </Nav.Link>
        </Nav.Item>
        <Nav.Item>
          <Nav.Link eventKey="progress" className="d-flex align-items-center">
            <GraphUp  className="me-2" />
            Progress Updates
          </Nav.Link>
        </Nav.Item>
        <Nav.Item>
          <Nav.Link eventKey="notifications" className="d-flex align-items-center">
            <Bell className="me-2" />
            Notifications
            {unreadCount > 0 && (
              <Badge bg="danger" className="ms-2">{unreadCount}</Badge>
            )}
          </Nav.Link>
        </Nav.Item>
      </Nav>

      <div className="tab-content">
        {activeTab === 'keyresults' && <ProgressUpdate key={`keyresults-${refreshKey}`} showKeyResultsOnly />}
        {activeTab === 'progress' && <ProgressUpdate key={`progress-${refreshKey}`} showProgressOnly />}
        {activeTab === 'notifications' && <NotificationsList key={`notifications-${refreshKey}`} />}
      </div>
    </div>
  );
};

// Notifications List Component
const NotificationsList = () => {
  const { notifications, markAsRead } = useNotifications();

  const handleMarkAsRead = async (notificationId) => {
    await markAsRead(notificationId);
  };

  return (
    <div>
      <h4 className="mb-3">Notifications</h4>
      {notifications.length === 0 ? (
        <div className="alert alert-info text-center">
          <Bell size={48} className="mb-3 d-block mx-auto" />
          <h5>No Notifications</h5>
          <p>You're all caught up! No new notifications.</p>
        </div>
      ) : (
        <div className="row">
          {notifications.map(notification => (
            <div key={notification.notificationId} className="col-12 mb-3">
              <div className={`card ${!notification.isRead ? 'border-primary' : ''}`}>
                <div className="card-body">
                  <div className="d-flex justify-content-between align-items-start">
                    <div className="flex-grow-1">
                      <p className="mb-2">{notification.message}</p>
                      <small className="text-muted">
                        {new Date(notification.createdAt).toLocaleString()}
                      </small>
                    </div>
                    {!notification.isRead && (
                      <Button 
                        variant="outline-primary" 
                        size="sm"
                        onClick={() => handleMarkAsRead(notification.notificationId)}
                      >
                        Mark as Read
                      </Button>
                    )}
                  </div>
                  {!notification.isRead && (
                    <Badge bg="primary" className="mt-2">New</Badge>
                  )}
                </div>
              </div>
            </div>
          ))}
        </div>
      )}
    </div>
  );
};

export default EmployeeDashboard;
