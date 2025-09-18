// components/Manager/TeamOverview.js
import React, { useState, useEffect } from 'react';
import managerService from '../../services/managerService';
import { Card, Row, Col, Spinner, Badge, ProgressBar, Alert, Table } from 'react-bootstrap';
import { People, Trophy, Target, TrendingUp, Clock, Award, PersonCheck, GraphUp } from 'react-bootstrap-icons';
import { toast } from 'react-toastify';

const TeamOverview = () => {
  const [teamData, setTeamData] = useState(null);
  const [loading, setLoading] = useState(true);

  const fetchTeamOverview = async () => {
    setLoading(true);
    try {
      const data = await managerService.getTeamOverview();
      setTeamData(data);
    } catch (error) {
      console.error('Error fetching team overview:', error);
      toast.error('Failed to fetch team overview');
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchTeamOverview();
  }, []);

  const getPerformanceColor = (percentage) => {
    if (percentage >= 85) return 'success';
    if (percentage >= 70) return 'warning';
    return 'danger';
  };

  const getStatusBadge = (status) => {
    const variants = {
      'Active': 'success',
      'InProgress': 'primary',
      'Completed': 'success',
      'NotStarted': 'secondary',
      'OnHold': 'warning'
    };
    return <Badge bg={variants[status] || 'secondary'}>{status}</Badge>;
  };

  if (loading) {
    return (
      <div className="text-center py-5">
        <Spinner animation="border" />
        <p className="mt-2">Loading team overview...</p>
      </div>
    );
  }

  if (!teamData) {
    return (
      <Alert variant="warning" className="text-center py-4">
        <People size={48} className="mb-3" />
        <h5>No Team Data Available</h5>
        <p className="mb-0">Unable to load team overview at this time.</p>
      </Alert>
    );
  }

  return (
    <>
      <div className="d-flex justify-content-between align-items-center mb-4">
        <div>
          <h4>
            <People className="me-2 text-primary" />
            Team Performance Overview
          </h4>
          <p className="text-muted mb-0">
            Monitor your team's progress and achievements
          </p>
        </div>
      </div>

      {/* Team Statistics Cards */}
      <Row className="mb-4">
        <Col md={3}>
          <Card className="text-center hover-lift h-100">
            <Card.Body>
              <People size={32} className="text-primary mb-3" />
              <h3 className="text-primary">{teamData.totalMembers}</h3>
              <p className="text-muted mb-0">Team Members</p>
            </Card.Body>
          </Card>
        </Col>
        <Col md={3}>
          <Card className="text-center hover-lift h-100">
            <Card.Body>
              <Bullseye size={32} className="text-info mb-3" />
              <h3 className="text-info">{teamData.activeObjectives}</h3>
              <p className="text-muted mb-0">Active Objectives</p>
            </Card.Body>
          </Card>
        </Col>
        <Col md={3}>
          <Card className="text-center hover-lift h-100">
            <Card.Body>
              <Trophy size={32} className="text-warning mb-3" />
              <h3 className="text-warning">{teamData.completedObjectives}</h3>
              <p className="text-muted mb-0">Completed</p>
            </Card.Body>
          </Card>
        </Col>
        <Col md={3}>
          <Card className="text-center hover-lift h-100">
            <Card.Body>
              <GraphUp size={32} className="text-success mb-3" />
              <h3 className="text-success">{teamData.averageProgress}%</h3>
              <p className="text-muted mb-0">Avg Progress</p>
            </Card.Body>
          </Card>
        </Col>
      </Row>

      {/* Team Progress Overview */}
      <Row className="mb-4">
        <Col lg={8}>
          <Card className="hover-lift h-100">
            <Card.Header>
              <h5 className="mb-0">
                <PersonCheck className="me-2" />
                Team Member Performance
              </h5>
            </Card.Header>
            <Card.Body>
              {teamData.teamMembers && teamData.teamMembers.length > 0 ? (
                <Table responsive>
                  <thead className="table-light">
                    <tr>
                      <th>Member</th>
                      <th>Active Tasks</th>
                      <th>Progress</th>
                      <th>Status</th>
                    </tr>
                  </thead>
                  <tbody>
                    {teamData.teamMembers.map((member) => (
                      <tr key={member.userId}>
                        <td>
                          <div>
                            <strong>{member.fullName}</strong>
                            <div className="text-muted small">{member.email}</div>
                          </div>
                        </td>
                        <td>
                          <Badge bg="primary" pill>{member.activeKeyResults || 0}</Badge>
                        </td>
                        <td>
                          <div className="d-flex align-items-center">
                            <span className="me-2 fw-bold">
                              {member.averageProgress || 0}%
                            </span>
                            <ProgressBar
                              now={member.averageProgress || 0}
                              variant={getPerformanceColor(member.averageProgress || 0)}
                              style={{ width: '80px', height: '8px' }}
                            />
                          </div>
                        </td>
                        <td>
                          {member.averageProgress >= 85 ? (
                            <Badge bg="success">Excellent</Badge>
                          ) : member.averageProgress >= 70 ? (
                            <Badge bg="warning">Good</Badge>
                          ) : (
                            <Badge bg="danger">Needs Focus</Badge>
                          )}
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </Table>
              ) : (
                <Alert variant="info" className="text-center">
                  <People size={48} className="mb-3" />
                  <p className="mb-0">No team members assigned yet.</p>
                </Alert>
              )}
            </Card.Body>
          </Card>
        </Col>
        
        <Col lg={4}>
          <Card className="hover-lift h-100">
            <Card.Header>
              <h5 className="mb-0">
                <Clock className="me-2" />
                Recent Activity
              </h5>
            </Card.Header>
            <Card.Body>
              {teamData.recentActivities && teamData.recentActivities.length > 0 ? (
                <div className="timeline">
                  {teamData.recentActivities.slice(0, 5).map((activity, index) => (
                    <div key={index} className="timeline-item mb-3">
                      <div className="d-flex">
                        <div className="flex-shrink-0">
                          <Award size={16} className="text-primary" />
                        </div>
                        <div className="flex-grow-1 ms-2">
                          <div className="small">
                            <strong>{activity.memberName}</strong>
                            <span className="text-muted"> {activity.action}</span>
                          </div>
                          <div className="text-muted small">{activity.timeAgo}</div>
                        </div>
                      </div>
                    </div>
                  ))}
                </div>
              ) : (
                <Alert variant="info" className="text-center">
                  <Clock size={24} className="mb-2" />
                  <small>No recent activities</small>
                </Alert>
              )}
            </Card.Body>
          </Card>
        </Col>
      </Row>

      {/* Objective Progress Summary */}
      <Row>
        <Col>
          <Card className="hover-lift">
            <Card.Header>
              <h5 className="mb-0">
                <Bullseye className="me-2" />
                Current Objectives Status
              </h5>
            </Card.Header>
            <Card.Body>
              {teamData.objectives && teamData.objectives.length > 0 ? (
                <Row>
                  {teamData.objectives.map((objective) => (
                    <Col md={6} lg={4} key={objective.objectiveId} className="mb-3">
                      <Card className="border h-100">
                        <Card.Body className="p-3">
                          <div className="d-flex justify-content-between align-items-start mb-2">
                            <h6 className="mb-0">{objective.title}</h6>
                            {getStatusBadge(objective.status)}
                          </div>
                          <div className="mb-2">
                            <div className="d-flex justify-content-between small mb-1">
                              <span>Progress</span>
                              <span>{Math.round(objective.progress)}%</span>
                            </div>
                            <ProgressBar
                              now={objective.progress}
                              variant={getPerformanceColor(objective.progress)}
                              style={{ height: '6px' }}
                            />
                          </div>
                          <div className="small text-muted">
                            {objective.completedKeyResults} of {objective.totalKeyResults} key results
                          </div>
                        </Card.Body>
                      </Card>
                    </Col>
                  ))}
                </Row>
              ) : (
                <Alert variant="info" className="text-center">
                  <Bullseye size={48} className="mb-3" />
                  <p className="mb-0">No active objectives found.</p>
                </Alert>
              )}
            </Card.Body>
          </Card>
        </Col>
      </Row>
    </>
  );
};

export default TeamOverview;
