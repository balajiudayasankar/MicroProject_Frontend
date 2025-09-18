// components/Manager/ManagerDashboard.js
import React, { useState } from 'react';
import { useAuth } from '../../contexts/AuthContext';
import TeamObjective from './TeamObjective';
import ApprovalPage from './ApprovalPage';
import TeamManagement from './TeamManagement';
import ObjectiveCompletion from './ObjectiveCompletion'; // NEW
import ObjectiveHistory from './ObjectiveHistory'; // NEW
import TeamOverview from './TeamOverview'; // NEW
import { Nav, Button, Badge } from 'react-bootstrap';
import { 
  ClipboardCheck, 
  People, 
  CheckCircle, 
  BoxArrowRight, 
  PersonPlus, 
  ArrowClockwise, 
  Trophy, 
  Clock,
  BarChart // NEW
} from 'react-bootstrap-icons';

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
        {/* NEW: Completion Tab */}
        <Nav.Item>
          <Nav.Link eventKey="completion" className="d-flex align-items-center">
            <Trophy className="me-2" />
            Submit Completion
          </Nav.Link>
        </Nav.Item>
        {/* NEW: History Tab */}
        <Nav.Item>
          <Nav.Link eventKey="history" className="d-flex align-items-center">
            <Clock className="me-2" />
            Objective History
          </Nav.Link>
        </Nav.Item>
        {/* UPDATED: Team Overview */}
        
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
        {/* NEW: Completion Component */}
        {activeTab === 'completion' && <ObjectiveCompletion key={`completion-${refreshKey}`} />}
        {/* NEW: History Component */}
        {activeTab === 'history' && <ObjectiveHistory key={`history-${refreshKey}`} />}
        {/* UPDATED: Real Team Overview */}
        {/* {activeTab === 'team' && <TeamOverview key={`team-${refreshKey}`} />} */}
        {activeTab === 'manage-team' && <TeamManagement key={`team-${refreshKey}`} />}
      </div>
    </div>
  );
};

export default ManagerDashboard;
