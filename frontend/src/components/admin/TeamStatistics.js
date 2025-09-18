import React from 'react';
import { Row, Col, Card, ProgressBar } from 'react-bootstrap';
import { BarChart, GraphUp, PieChart, Person } from 'react-bootstrap-icons';

const TeamStatistics = ({ statistics, overview }) => {
  if (!statistics || !overview) return null;

  const assignmentRate = statistics.totalEmployees > 0
    ? (statistics.assignedEmployees / statistics.totalEmployees * 100)
    : 0;

  const managerUtilization = statistics.totalManagers > 0
    ? (statistics.managersWithTeams / statistics.totalManagers * 100)
    : 0;

  const getProgressVariant = (value) => {
    if (value >= 80) return 'success';
    if (value >= 50) return 'warning';
    return 'danger';
  };

  return (
    <Row>
      <Col lg={6}>
        <Card className="hover-lift" style={{ borderColor: '#ff6600' }}>
          <Card.Header style={{ backgroundColor: '#fff4e6' }}>
            <h5 className="d-flex align-items-center mb-0" style={{ color: '#e07a1f' }}>
              <BarChart className="me-2" />
              Assignment Overview
            </h5>
          </Card.Header>
          <Card.Body>
            <div className="mb-4">
              <div className="d-flex justify-content-between align-items-center">
                <span style={{ color: '#804000' }}>Employee Assignment Rate</span>
                <span className="fw-bold" style={{ color: '#e07a1f' }}>{assignmentRate.toFixed(1)}%</span>
              </div>
              <ProgressBar
                now={assignmentRate}
                variant={getProgressVariant(assignmentRate)}
                className="mb-2"
                style={{ height: '12px' }}
              />
              <small style={{ color: '#804000' }}>
                {statistics.assignedEmployees} of {statistics.totalEmployees} employees assigned
              </small>
            </div>

            <div className="mb-4">
              <div className="d-flex justify-content-between align-items-center">
                <span style={{ color: '#804000' }}>Manager Utilization</span>
                <span className="fw-bold" style={{ color: '#e07a1f' }}>{managerUtilization.toFixed(1)}%</span>
              </div>
              <ProgressBar
                now={managerUtilization}
                variant={getProgressVariant(managerUtilization)}
                className="mb-2"
                style={{ height: '12px' }}
              />
              <small style={{ color: '#804000' }}>
                {statistics.managersWithTeams} of {statistics.totalManagers} managers have teams
              </small>
            </div>
          </Card.Body>
        </Card>
      </Col>

      <Col lg={6}>
        <Card className="hover-lift" style={{ borderColor: '#ff6600' }}>
          <Card.Header style={{ backgroundColor: '#fff4e6' }}>
            <h5 className="d-flex align-items-center mb-0" style={{ color: '#e07a1f' }}>
              <PieChart className="me-2" />
              Team Distribution
            </h5>
          </Card.Header>
          <Card.Body>
            <Row>
              <Col xs={6} className="text-center mb-3">
                <div style={{ backgroundColor: '#fff4e6', borderRadius: '8px', padding: '1rem' }}>
                  <Person size={24} style={{ color: '#e07a1f' }} />
                  <h4 style={{ color: '#e07a1f' }}>{statistics.averageTeamSize}</h4>
                  <small style={{ color: '#804000' }}>Average Team Size</small>
                </div>
              </Col>
              <Col xs={6} className="text-center mb-3">
                <div style={{ backgroundColor: '#fff4e6', borderRadius: '8px', padding: '1rem' }}>
                  <GraphUp size={24} style={{ color: '#e07a1f' }} />
                  <h4 style={{ color: '#e07a1f' }}>{statistics.largestTeamSize}</h4>
                  <small style={{ color: '#804000' }}>Largest Team Size</small>
                </div>
              </Col>
            </Row>

            <hr style={{ borderColor: '#ffd699' }} />

            <div className="mb-2 d-flex justify-content-between" style={{ color: '#804000' }}>
              <span>Managers with Teams:</span>
              <span className="fw-bold" style={{ color: '#228B22' }}>{statistics.managersWithTeams}</span>
            </div>

            <div className="mb-2 d-flex justify-content-between" style={{ color: '#804000' }}>
              <span>Managers without Teams:</span>
              <span className="fw-bold" style={{ color: '#e07a1f' }}>{statistics.managersWithNoTeam}</span>
            </div>

            <div className="d-flex justify-content-between" style={{ color: '#804000' }}>
              <span>Unassigned Employees:</span>
              <span className="fw-bold" style={{ color: '#cc3300' }}>{statistics.unassignedEmployees}</span>
            </div>
          </Card.Body>
        </Card>
      </Col>
    </Row>
  );
};

export default TeamStatistics;
