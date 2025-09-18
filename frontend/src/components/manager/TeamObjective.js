import React, { useState, useEffect } from 'react';
import objectiveService from '../../services/objectiveService';
import progressService from '../../services/progressService';
import managerService from '../../services/managerService';
import { Card, Button, Modal, Form, Spinner, Accordion, Badge, Row, Col, ProgressBar, Alert } from 'react-bootstrap';
import { Plus, Bullseye, CheckCircle, Clock, XCircle, ArrowClockwise } from 'react-bootstrap-icons';
import { Line, Bar } from 'react-chartjs-2';
import { toast } from 'react-toastify';
import { formatDate } from '../../utils/formatters';
import {
  Chart as ChartJS,
  CategoryScale,
  LinearScale,
  PointElement,
  LineElement,
  BarElement,
  Tooltip,
  Legend,
} from 'chart.js';

ChartJS.register(
  CategoryScale,
  LinearScale,
  PointElement,
  LineElement,
  BarElement,
  Tooltip,
  Legend
);

const TeamObjective = () => {
  const [objectives, setObjectives] = useState([]);
  const [myTeam, setMyTeam] = useState([]);
  const [loading, setLoading] = useState(true);
  const [modalVisible, setModalVisible] = useState(false);
  const [selectedObjective, setSelectedObjective] = useState(null);
  const [keyResults, setKeyResults] = useState([{ title: '', targetType: 'Number', targetValue: 0, assignedToId: '' }]);
  const [saving, setSaving] = useState(false);

  const fetchData = async () => {
    setLoading(true);
    try {
      const [objData, teamData] = await Promise.all([
        objectiveService.getAssignedObjectives(),
        managerService.getMyTeam().catch(() => []),
      ]);
      setObjectives(objData);
      setMyTeam(teamData);
    } catch (error) {
      console.error('Error fetching objectives:', error);
      toast.error('Failed to fetch objectives');
      setObjectives([]);
      setMyTeam([]);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchData();
  }, []);

  const openKeyResultModal = (objective) => {
    if (myTeam.length === 0) {
      toast.warn('Please add team members first in the "Manage Team" section before creating key results.');
      return;
    }
    setSelectedObjective(objective);
    setKeyResults([{ title: '', targetType: 'Number', targetValue: 0, assignedToId: '' }]);
    setModalVisible(true);
  };

  const addKeyResult = () => {
    setKeyResults([...keyResults, { title: '', targetType: 'Number', targetValue: 0, assignedToId: '' }]);
  };

  const updateKeyResult = (index, field, value) => {
    const updated = [...keyResults];
    updated[index][field] = value;
    setKeyResults(updated);
  };

  const removeKeyResult = (index) => {
    if (keyResults.length > 1) {
      setKeyResults(keyResults.filter((_, i) => i !== index));
    }
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    if (!selectedObjective) return;

    setSaving(true);
    try {
      const validKeyResults = keyResults.filter(kr => kr.title && kr.assignedToId && kr.targetValue > 0);
      await progressService.createKeyResults(selectedObjective.objectiveId, validKeyResults);
      toast.success('Key results created successfully');
      fetchData();
      setModalVisible(false);
    } catch (error) {
      toast.error('Failed to create key results');
    } finally {
      setSaving(false);
    }
  };

  const getStatusBadge = (status) => {
    const variants = {
      Planned: 'secondary',
      Active: 'primary',
      Completed: 'success',
      Archived: 'dark'
    };
    return <Badge bg={variants[status] || 'secondary'}>{status}</Badge>;
  };

  const getProgressVariant = (percentage) => {
    if (percentage >= 80) return 'success';
    if (percentage >= 50) return 'warning';
    return 'danger';
  };

  // --- Chart Data for All Objectives ---
  const objectivesChartData = {
    labels: objectives.map(o => o.title),
    datasets: [
      {
        label: 'Overall Progress (%)',
        data: objectives.map(o => {
          const completedKRs = o.keyResults?.filter(kr => kr.status === 'Completed').length || 0;
          const totalKRs = o.keyResults?.length || 0;
          return totalKRs > 0 ? Math.round((completedKRs / totalKRs) * 100) : 0;
        }),
        borderColor: 'rgb(54,162,235)',
        backgroundColor: 'rgba(54,162,235,0.2)',
        tension: 0.3,
        pointRadius: 6,
        pointHoverRadius: 10,
        fill: false,
      },
    ],
  };

  const objectivesChartOptions = {
    responsive: true,
    plugins: {
      legend: { display: false },
      title: { display: true, text: 'Objectives Completion Progress' },
    },
    scales: {
      y: { min: 0, max: 100, title: { display: true, text: 'Progress %' } },
      x: { title: { display: true, text: 'Objectives' } },
    },
  };

  if (loading) {
    return (
      <div className="text-center py-5">
        <Spinner animation="border" />
        <p className="mt-2">Loading objectives...</p>
      </div>
    );
  }

  return (
    <>
      <div className="d-flex justify-content-between align-items-center mb-3">
        <h4>My Objectives</h4>
        <Button variant="outline-primary" onClick={fetchData} size="sm">
          <ArrowClockwise className="me-2" />
          Refresh
        </Button>
      </div>

      {/* Visualization - Line Chart for All Objectives */}
      {objectives.length > 0 && (
        <div style={{height:250, marginBottom:'1.5rem'}}>
          <Line data={objectivesChartData} options={objectivesChartOptions} />
        </div>
      )}

      {/* Show team message if no team members */}
      {myTeam.length === 0 && (
        <Alert variant="warning" className="mb-4">
          <strong>No Team Members!</strong> Please go to "Manage Team" tab to add employees to your team before creating key results.
        </Alert>
      )}

      {objectives.length === 0 ? (
        <div className="text-center py-5">
          <Bullseye size={64} className="text-muted mb-3" />
          <h5>No Objectives Assigned</h5>
          <p className="text-muted">You don't have any objectives assigned yet.</p>
        </div>
      ) : (
        <Accordion defaultActiveKey="0">
          {objectives.map((objective, index) => {
            const completedKRs = objective.keyResults?.filter(kr => kr.status === 'Completed').length || 0;
            const totalKRs = objective.keyResults?.length || 0;
            const overallProgress = totalKRs > 0 ? (completedKRs / totalKRs) * 100 : 0;

            // --- Per-objective Chart Data for Assigned Key Results ---
            const krChartData = {
              labels: objective.keyResults?.map(kr => kr.title),
              datasets: [
                {
                  label: 'Progress (%)',
                  data: objective.keyResults?.map(kr => kr.targetValue > 0 ? Math.round((kr.currentValue / kr.targetValue) * 100) : 0),
                  backgroundColor: objective.keyResults?.map(kr =>
                    kr.status === 'Completed' ? 'rgba(40,167,69,0.7)' : 'rgba(255,193,7,0.7)'
                  ),
                  borderRadius: 4,
                },
              ],
            };

            const krChartOptions = {
              plugins: {
                legend: { display: false },
                title: { display: true, text: 'Key Results Progress for Objective' },
              },
              scales: {
                y: { min: 0, max: 100, title: { display: true, text: 'Progress %' } },
                x: { title: { display: true, text: 'Key Results' } },
              },
            };

            return (
              <Accordion.Item eventKey={index.toString()} key={objective.objectiveId}>
                <Accordion.Header>
                  <div className="d-flex justify-content-between w-100 me-3">
                    <div>
                      <strong>{objective.title}</strong>
                      <div className="text-muted small">
                        {formatDate(objective.startDate)} - {formatDate(objective.endDate)}
                      </div>
                    </div>
                    <div className="d-flex align-items-center">
                      {getStatusBadge(objective.status)}
                      <span className="ms-2 small text-muted">{totalKRs} KRs</span>
                    </div>
                  </div>
                </Accordion.Header>
                <Accordion.Body>
                  {/* Per-objective visualization - Bar Chart for Key Results */}
                  {objective.keyResults && objective.keyResults.length > 0 && (
                    <div style={{height:180, marginBottom:'1rem'}}>
                      <Bar data={krChartData} options={krChartOptions} />
                    </div>
                  )}

                  <Row>
                    <Col md={8}>
                      <p>{objective.description}</p>
                      {totalKRs > 0 && (
                        <div className="mb-3">
                          <div className="d-flex justify-content-between mb-1">
                            <small>Overall Progress</small>
                            <small>{Math.round(overallProgress)}%</small>
                          </div>
                          <ProgressBar 
                            variant={getProgressVariant(overallProgress)} 
                            now={overallProgress} 
                            style={{ height: '8px' }}
                          />
                        </div>
                      )}
                      <div className="d-flex gap-2 mb-3">
                        <Button 
                          variant="primary" 
                          size="sm" 
                          onClick={() => openKeyResultModal(objective)}
                          disabled={myTeam.length === 0}
                        >
                          <Plus className="me-1" />
                          Add Key Results
                        </Button>
                      </div>
                    </Col>
                  </Row>

                  {objective.keyResults && objective.keyResults.length > 0 && (
                    <div>
                      <h6 className="mb-3">Key Results ({objective.keyResults.length})</h6>
                      <Row>
                        {objective.keyResults.map((kr) => {
                          const progress = kr.targetValue > 0 ? (kr.currentValue / kr.targetValue) * 100 : 0;
                          return (
                            <Col md={6} key={kr.keyResultId} className="mb-3">
                              <Card className="h-100">
                                <Card.Body>
                                  <div className="d-flex justify-content-between align-items-start mb-2">
                                    <Card.Title className="h6 mb-0">{kr.title}</Card.Title>
                                    {kr.status === 'Completed' && <CheckCircle className="text-success" />}
                                    {kr.status === 'InProgress' && <Clock className="text-warning" />}
                                    {kr.status === 'NotStarted' && <XCircle className="text-secondary" />}
                                  </div>
                                  <p className="small text-muted mb-2">
                                    Assigned to: <strong>{kr.assignedTo}</strong>
                                  </p>
                                  <div className="mb-2">
                                    <div className="d-flex justify-content-between small">
                                      <span>Progress</span>
                                      <span>{kr.currentValue} / {kr.targetValue} ({Math.round(progress)}%)</span>
                                    </div>
                                    <ProgressBar 
                                      variant={getProgressVariant(progress)} 
                                      now={progress} 
                                      style={{ height: '6px' }}
                                      className="mt-1"
                                    />
                                  </div>
                                  <Badge bg={kr.status === 'Completed' ? 'success' : kr.status === 'InProgress' ? 'warning' : 'secondary'} className="small">
                                    {kr.status}
                                  </Badge>
                                </Card.Body>
                              </Card>
                            </Col>
                          );
                        })}
                      </Row>
                    </div>
                  )}
                </Accordion.Body>
              </Accordion.Item>
            );
          })}
        </Accordion>
      )}

      {/* Key Result Creation Modal */}
      <Modal show={modalVisible} onHide={() => setModalVisible(false)} size="lg" backdrop="static">
        <Modal.Header closeButton>
          <Modal.Title>Add Key Results to "{selectedObjective?.title}"</Modal.Title>
        </Modal.Header>
        <Form onSubmit={handleSubmit}>
          <Modal.Body style={{ maxHeight: '500px', overflowY: 'auto' }}>
            {keyResults.map((kr, index) => (
              <Card key={index} className="mb-3">
                <Card.Body>
                  <div className="d-flex justify-content-between align-items-center mb-3">
                    <h6>Key Result #{index + 1}</h6>
                    {keyResults.length > 1 && (
                      <Button variant="outline-danger" size="sm" onClick={() => removeKeyResult(index)}>
                        Remove
                      </Button>
                    )}
                  </div>
                  <Form.Group className="mb-3">
                    <Form.Label>Title</Form.Label>
                    <Form.Control
                      type="text"
                      value={kr.title}
                      onChange={(e) => updateKeyResult(index, 'title', e.target.value)}
                      required
                    />
                  </Form.Group>
                  <Row>
                    <Col md={6}>
                      <Form.Group className="mb-3">
                        <Form.Label>Target Type</Form.Label>
                        <Form.Select
                          value={kr.targetType}
                          onChange={(e) => updateKeyResult(index, 'targetType', e.target.value)}
                        >
                          <option value="Number">Number</option>
                          <option value="Percentage">Percentage</option>
                        </Form.Select>
                      </Form.Group>
                    </Col>
                    <Col md={6}>
                      <Form.Group className="mb-3">
                        <Form.Label>Target Value</Form.Label>
                        <Form.Control
                          type="number"
                          min="1"
                          value={kr.targetValue}
                          onChange={(e) => updateKeyResult(index, 'targetValue', parseInt(e.target.value) || 0)}
                          required
                        />
                      </Form.Group>
                    </Col>
                  </Row>
                  <Form.Group>
                    <Form.Label>Assign to Team Member</Form.Label>
                    <Form.Select
                      value={kr.assignedToId}
                      onChange={(e) => updateKeyResult(index, 'assignedToId', e.target.value)}
                      required
                    >
                      <option value="" disabled selected>Select a team member</option>
                      {myTeam.map(member => (
                        <option key={member.userId} value={member.userId}>
                          {member.fullName} ({member.email})
                        </option>
                      ))}
                    </Form.Select>
                  </Form.Group>
                </Card.Body>
              </Card>
            ))}
            <Button variant="outline-primary" onClick={addKeyResult} className="mb-3">
              <Plus className="me-2" />
              Add Another Key Result
            </Button>
          </Modal.Body>
          <Modal.Footer>
            <Button variant="secondary" onClick={() => setModalVisible(false)}>
              Cancel
            </Button>
            <Button variant="primary" type="submit" disabled={saving}>
              {saving ? 'Creating...' : 'Create Key Results'}
            </Button>
          </Modal.Footer>
        </Form>
      </Modal>
    </>
  );
};

export default TeamObjective;
