import React, { useState, useEffect } from 'react';
import { Container, Row, Col, Card, Button, Badge, Spinner, Alert } from 'react-bootstrap';
import { People, PersonPlus, PersonDash, Diagram3, BarChart } from 'react-bootstrap-icons';
import { toast } from 'react-toastify';
import teamManagementService from '../../services/teamManagementService';
import TeamOverview from './TeamOverview';
import RoleManagement from './RoleManagement';
import TeamAssignments from './TeamAssignments';
import TeamStatistics from './TeamStatistics';

const TeamManagement = () => {
  const [activeTab, setActiveTab] = useState('overview');
  const [loading, setLoading] = useState(true);
  const [refreshKey, setRefreshKey] = useState(0);
  const [teamData, setTeamData] = useState(null);
  const [error, setError] = useState(null);

  useEffect(() => {
    fetchTeamData();
  }, [refreshKey]);

  const fetchTeamData = async () => {
    setLoading(true);
    setError(null);
    try {
      const [overview, statistics] = await Promise.all([
        teamManagementService.getTeamOverview(),
        teamManagementService.getTeamStatistics()
      ]);
      setTeamData({ overview, statistics });
    } catch (error) {
      console.error('Error fetching team data:', error);
      setError(error.message);
      toast.error('Failed to load team data');
    } finally {
      setLoading(false);
    }
  };

  const handleRefresh = () => {
    setRefreshKey(prev => prev + 1);
    toast.info('Refreshing team data...');
  };

  if (loading) {
    return (
      <Container fluid className="p-4">
        <div className="text-center py-5" style={{ color: '#ff6600' }}>
          <Spinner animation="border" variant="warning" />
          <p className="mt-3">Loading team management...</p>
        </div>
      </Container>
    );
  }

  if (error) {
    return (
      <Container fluid className="p-4">
        <Alert variant="danger">
          <Alert.Heading>Error Loading Team Data</Alert.Heading>
          <p>{error}</p>
          <Button variant="outline-danger" onClick={handleRefresh} style={{ borderColor: '#ff6600', color: '#ff6600' }}>
            Try Again
          </Button>
        </Alert>
      </Container>
    );
  }

  return (
    <Container fluid className="p-4">
      {/* Header */}
      <div className="d-flex justify-content-between align-items-center mb-4">
        <div>
          <h2 className="text-gradient-primary mb-2" style={{ color: '#e65c00' }}>
            <People className="me-3" />
            Team Management
          </h2>
          <p className="text-muted mb-0">Manage roles, teams, and organizational structure</p>
        </div>
        <Button 
          variant="outline-warning" 
          onClick={handleRefresh} 
          className="hover-lift" 
          style={{ borderColor: '#ff6600', color: '#ff6600' }}
        >
          <BarChart className="me-2" />
          Refresh Data
        </Button>
      </div>

      {/* Quick Stats Cards */}
      {teamData && (
        <Row className="mb-4">
          <Col md={3}>
            <Card className="text-center hover-lift animate-fadeInUp" style={{ borderTop: '4px solid #ff6600' }}>
              <Card.Body>
                <div className="text-warning mb-2" style={{ color: '#ff6600' }}>
                  <People size={32} />
                </div>
                <h4 className="text-warning" style={{ color: '#e65c00' }}>{teamData.statistics.totalManagers}</h4>
                <p className="text-muted mb-0">Total Managers</p>
              </Card.Body>
            </Card>
          </Col>
          <Col md={3}>
            <Card className="text-center hover-lift animate-fadeInUp" style={{ animationDelay: '0.1s', borderTop: '4px solid #ff6600' }}>
              <Card.Body>
                <div className="text-success mb-2" style={{ color: '#e67e22' }}>
                  <PersonPlus size={32} />
                </div>
                <h4 className="text-success" style={{ color: '#e65c00' }}>{teamData.statistics.totalEmployees}</h4>
                <p className="text-muted mb-0">Total Employees</p>
              </Card.Body>
            </Card>
          </Col>
          <Col md={3}>
            <Card className="text-center hover-lift animate-fadeInUp" style={{ animationDelay: '0.2s', borderTop: '4px solid #ff6600' }}>
              <Card.Body>
                <div className="text-warning mb-2" style={{ color: '#ff6600' }}>
                  <PersonDash size={32} />
                </div>
                <h4 className="text-warning" style={{ color: '#e65c00' }}>{teamData.statistics.unassignedEmployees}</h4>
                <p className="text-muted mb-0">Unassigned</p>
              </Card.Body>
            </Card>
          </Col>
          <Col md={3}>
            <Card className="text-center hover-lift animate-fadeInUp" style={{ animationDelay: '0.3s', borderTop: '4px solid #ff6600' }}>
              <Card.Body>
                <div className="text-info mb-2" style={{ color: '#ff8800' }}>
                  <Diagram3 size={32} />
                </div>
                <h4 className="text-info" style={{ color: '#e65c00' }}>{teamData.statistics.averageTeamSize.toFixed(1)}</h4>
                <p className="text-muted mb-0">Avg Team Size</p>
              </Card.Body>
            </Card>
          </Col>
        </Row>
      )}

      {/* Navigation Tabs */}
      <Card className="mb-4 animate-fadeInUp" style={{ borderColor: '#ff6600' }}>
        <Card.Body className="p-0">
          <div className="nav nav-pills nav-fill" style={{ padding: '1rem' }}>
            <button
              className={`btn ${activeTab === 'overview' ? 'btn-warning' : 'btn-outline-warning'} mx-1`}
              onClick={() => setActiveTab('overview')}
              style={{ borderColor: '#ff6600' }}
            >
              <Diagram3 className="me-2" />
              Team Overview
            </button>
            <button
              className={`btn ${activeTab === 'roles' ? 'btn-warning' : 'btn-outline-warning'} mx-1`}
              onClick={() => setActiveTab('roles')}
              style={{ borderColor: '#ff6600' }}
            >
              <PersonPlus className="me-2" />
              Role Management
            </button>
            <button
              className={`btn ${activeTab === 'assignments' ? 'btn-warning' : 'btn-outline-warning'} mx-1`}
              onClick={() => setActiveTab('assignments')}
              style={{ borderColor: '#ff6600' }}
            >
              <People className="me-2" />
              Team Assignments
            </button>
            <button
              className={`btn ${activeTab === 'statistics' ? 'btn-warning' : 'btn-outline-warning'} mx-1`}
              onClick={() => setActiveTab('statistics')}
              style={{ borderColor: '#ff6600' }}
            >
              <BarChart className="me-2" />
              Analytics
            </button>
          </div>
        </Card.Body>
      </Card>

      {/* Tab Content */}
      <div className="animate-fadeInUp">
        {activeTab === 'overview' && (
          <TeamOverview
            teamData={teamData}
            onRefresh={handleRefresh}
          />
        )}
        {activeTab === 'roles' && (
          <RoleManagement
            onRefresh={handleRefresh}
          />
        )}
        {activeTab === 'assignments' && (
          <TeamAssignments
            teamData={teamData}
            onRefresh={handleRefresh}
          />
        )}
        {activeTab === 'statistics' && (
          <TeamStatistics
            statistics={teamData?.statistics}
            overview={teamData?.overview}
          />
        )}
      </div>
    </Container>
  );
};

export default TeamManagement;
