import React, { useState } from 'react';
import UserManagement from './UserManagement';
import ObjectiveManagement from './ObjectiveManagement';
import { Nav, Button } from 'react-bootstrap';
import { PersonCircle, ClipboardData, ArrowClockwise } from 'react-bootstrap-icons';

const AdminDashboard = () => {
  const [activeTab, setActiveTab] = useState('users');
  const [refreshKey, setRefreshKey] = useState(0);

  const handleRefresh = () => {
    setRefreshKey(prev => prev + 1);
  };

  return (
    <div className="container-fluid p-3">
      <div className="d-flex justify-content-between align-items-center mb-4">
        <h2>Admin Dashboard</h2>
        <Button variant="outline-primary" onClick={handleRefresh} size="sm">
          <ArrowClockwise className="me-2" />
          Refresh
        </Button>
      </div>

      <Nav fill variant="tabs" activeKey={activeTab} onSelect={(k) => setActiveTab(k)}>
        <Nav.Item>
          <Nav.Link eventKey="users">
            <PersonCircle className="me-1" />
            User Management
          </Nav.Link>
        </Nav.Item>
        <Nav.Item>
          <Nav.Link eventKey="objectives">
            <ClipboardData className="me-1" />
            Objective Management
          </Nav.Link>
        </Nav.Item>
      </Nav>

      <div className="mt-4">
        {activeTab === 'users' && <UserManagement key={`users-${refreshKey}`} />}
        {activeTab === 'objectives' && <ObjectiveManagement key={`objectives-${refreshKey}`} />}
      </div>
    </div>
  );
};

export default AdminDashboard;
