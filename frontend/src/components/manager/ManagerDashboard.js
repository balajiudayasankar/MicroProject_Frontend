import React, { useState } from 'react';
import { useAuth } from '../../contexts/AuthContext';
import TeamObjective from './TeamObjective';
import ApprovalPage from './ApprovalPage';
import TeamManagement from './TeamManagement'; // New component
import { Nav, Button, Badge } from 'react-bootstrap';
import { ClipboardCheck, People, CheckCircle, BoxArrowRight, PersonPlus, ArrowClockwise } from 'react-bootstrap-icons';

const ManagerDashboard = () => {
  const { user, logout } = useAuth();
  const [activeTab, setActiveTab] = useState('objectives');
  const [refreshKey, setRefreshKey] = useState(0);

  const handleRefresh = () => {
    setRefreshKey(prev => prev + 1);
  };

  return (
    <div className="container-fluid p-3">
      <div className="d-flex justify-content-between align-items-center mb-4">
        <div>
          <h2 className="mb-1">Manager Dashboard</h2>
          <p className="text-muted">Welcome back, {user?.fullName}</p>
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

      <Nav fill variant="pills" activeKey={activeTab} onSelect={(k) => setActiveTab(k)} className="mb-4">
        <Nav.Item>
          <Nav.Link eventKey="objectives" className="d-flex align-items-center">
            <ClipboardCheck className="me-2" />
            My Objectives
          </Nav.Link>
        </Nav.Item>
        <Nav.Item>
          <Nav.Link eventKey="approvals" className="d-flex align-items-center">
            <CheckCircle className="me-2" />
            Pending Approvals
            <Badge bg="warning" className="ms-2">!</Badge>
          </Nav.Link>
        </Nav.Item>
        <Nav.Item>
          <Nav.Link eventKey="team" className="d-flex align-items-center">
            <People className="me-2" />
            Team Overview
          </Nav.Link>
        </Nav.Item>
        <Nav.Item>
          <Nav.Link eventKey="manage-team" className="d-flex align-items-center">
            <PersonPlus className="me-2" />
            Manage Team
          </Nav.Link>
        </Nav.Item>
      </Nav>

      <div className="tab-content">
        {activeTab === 'objectives' && <TeamObjective key={`objectives-${refreshKey}`} />}
        {activeTab === 'approvals' && <ApprovalPage key={`approvals-${refreshKey}`} />}
        {activeTab === 'team' && (
          <div className="alert alert-info">
            <h5>Team Overview</h5>
            <p>Team performance metrics and overview coming soon...</p>
          </div>
        )}
        {activeTab === 'manage-team' && <TeamManagement key={`team-${refreshKey}`} />}
      </div>
    </div>
  );
};

export default ManagerDashboard;
