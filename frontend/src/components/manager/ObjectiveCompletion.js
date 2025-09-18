import React, { useState, useEffect } from 'react';
import managerService from '../../services/managerService';
import {
  Card, Button, Modal, Form, Spinner, Badge, Row, Col, ProgressBar, Alert
} from 'react-bootstrap';
import { Trophy, CheckCircle, Clock, Send, ArrowClockwise, FileEarmark, Bullseye } from 'react-bootstrap-icons';
import { toast } from 'react-toastify';
import { formatDate } from '../../utils/formatters';

// Helper to calculate progress percentage safely
const calculateOverallProgress = (completed, total) => {
  if (!total || total === 0) return 0;
  return Math.round((completed / total) * 100);
};

const ObjectiveCompletion = () => {
  const [objectives, setObjectives] = useState([]);
  const [loading, setLoading] = useState(true);
  const [modalVisible, setModalVisible] = useState(false);
  const [selectedObjective, setSelectedObjective] = useState(null);
  const [completionNotes, setCompletionNotes] = useState('');
  const [submitting, setSubmitting] = useState(false);
  const [validated, setValidated] = useState(false);

  useEffect(() => {
    fetchCompletableObjectives();
  }, []);

  const fetchCompletableObjectives = async () => {
    setLoading(true);
    try {
      const data = await managerService.getActiveObjectives();
      setObjectives(data);
    } catch (error) {
      toast.error('Failed to fetch objectives');
      setObjectives([]);
    } finally {
      setLoading(false);
    }
  };

  const openCompletionModal = (objective) => {
    setSelectedObjective(objective);
    setCompletionNotes('');
    setValidated(false);
    setModalVisible(true);
  };

  const handleCompletionNotesChange = (e) => setCompletionNotes(e.target.value);

  const handleSubmitCompletion = async (e) => {
    e.preventDefault();
    if (completionNotes.trim() === '') {
      setValidated(true);
      return;
    }
    setValidated(false);
    setSubmitting(true);
    try {
      await managerService.submitObjectiveCompletion(selectedObjective.objectiveId, completionNotes.trim());

      toast.success('Submitted for admin approval!');
      setModalVisible(false);
      setSelectedObjective(null);
      setCompletionNotes('');
      fetchCompletableObjectives();
    } catch (error) {
      toast.error(error?.response?.data?.message || error.message || 'Submission failed.');
    } finally {
      setSubmitting(false);
    }
  };

  const canSubmitCompletion = (objective) => {
    const overallProgress = calculateOverallProgress(
      objective.completedKeyResults,
      objective.totalKeyResults
    );
    return (
      overallProgress >= 70 &&
      (objective.status === 'Active' || objective.status === 'InProgress' || objective.status === 'Planned')
    );
  };

  const getStatusBadge = (status) => {
    const variants = {
      Active: 'primary',
      InProgress: 'warning',
      Completed: 'success',
      PendingApproval: 'info',
    };
    return <Badge bg={variants[status] || 'secondary'}>{status}</Badge>;
  };

  const getProgressVariant = (percentage) => {
    if (percentage >= 90) return 'success';
    if (percentage >= 70) return 'warning';
    return 'danger';
  };

  if (loading) {
    return (
      <div className="text-center py-5">
        <Spinner animation="border" />
        <div className="mt-2">Loading objectives...</div>
      </div>
    );
  }

  return (
    <div className="container-fluid">
      <div className="d-flex justify-content-between align-items-center mb-4 pb-2 border-bottom">
        <div>
          <h2 className="mb-1">
            <Trophy className="text-warning me-2" size={32} />
            Objective Completion Submission
          </h2>
          <div className="text-muted">
            Submit objectives for admin approval once they reach <strong>70%+</strong> completion.
          </div>
        </div>
        <Button variant="outline-primary" onClick={fetchCompletableObjectives} size="sm">
          <ArrowClockwise className="me-2" />
          Refresh
        </Button>
      </div>

      <Row className="gy-4">
        {objectives.length === 0 && (
          <Col xs={12}>
            <Alert variant="info" className="text-center py-5">
              <Bullseye size={48} className="mb-3 d-block mx-auto" />
              <h5>No Objectives Ready for Completion</h5>
              <p className="mb-0">Objectives need to reach 70%+ progress to be submitted for admin approval.</p>
            </Alert>
          </Col>
        )}

        {objectives.map((objective) => {
          const overallProgress = calculateOverallProgress(
            objective.completedKeyResults,
            objective.totalKeyResults
          );

          return (
            <Col md={6} xl={4} key={objective.objectiveId}>
              <Card className="shadow-sm h-100">
                <Card.Body>
                  <div className="d-flex justify-content-between align-items-center mb-2">
                    <div>
                      <h5 className="mb-0">{objective.title}</h5>
                      <div className="text-muted" style={{ fontSize: '0.95em' }}>
                        {formatDate(objective.startDate)} - {formatDate(objective.endDate)}
                      </div>
                    </div>
                    <div>{getStatusBadge(objective.status)}</div>
                  </div>
                  <div className="mb-3 text-muted small" style={{ minHeight: '2.2em' }}>
                    <span>Description:</span> <span className="fw-normal">{objective.description}</span>
                  </div>

                  <div className="mb-2 d-flex align-items-center">
                    <span className="me-2">Overall Progress</span>
                    <Badge bg={getProgressVariant(overallProgress)}>{overallProgress}%</Badge>
                  </div>
                  <ProgressBar
                    now={overallProgress}
                    variant={getProgressVariant(overallProgress)}
                    style={{ height: 8 }}
                    className="mb-3"
                  />

                  {/* Equal width summary boxes */}
                  <Row className="gy-3 text-center mb-3">
                    <Col xs={12} sm={4}>
                      <Card className="p-3 border-0 bg-success bg-opacity-10 rounded">
                        <CheckCircle className="text-success mb-2" size={28} />
                        <h5 className="mb-0 text-success">{objective.completedKeyResults}</h5>
                        <small className="text-muted">Completed</small>
                      </Card>
                    </Col>
                    <Col xs={12} sm={4}>
                      <Card className="p-3 border-0 bg-warning bg-opacity-10 rounded">
                        <Clock className="text-warning mb-2" size={28} />
                        <h5 className="mb-0 text-warning">{objective.inProgressKeyResults || 0}</h5>
                        <small className="text-muted">In Progress</small>
                      </Card>
                    </Col>
                    <Col xs={12} sm={4}>
                      <Card className="p-3 border-0 bg-primary bg-opacity-10 rounded">
                        <Bullseye className="text-primary mb-2" size={28} />
                        <h5 className="mb-0 text-primary">{objective.totalKeyResults}</h5>
                        <small className="text-muted">Total</small>
                      </Card>
                    </Col>
                  </Row>

                  {/* Status alerts */}
                  <div>
                    {overallProgress < 70 ? (
                      <Alert variant="warning" className="p-2 mb-1">
                        <strong>Not Ready:</strong> Needs at least 70% completion.
                      </Alert>
                    ) : objective.status === 'PendingApproval' ? (
                      <Alert variant="info" className="p-2 mb-1">
                        <strong>Already Submitted:</strong> Waiting for admin review.
                      </Alert>
                    ) : (
                      <Alert variant="success" className="p-2 mb-1">
                        <strong>Eligible:</strong> Ready for submission!
                      </Alert>
                    )}
                  </div>
                </Card.Body>
                <Card.Footer className="bg-white border-0 d-flex justify-content-end">
                  <Button
                    variant="success"
                    disabled={!canSubmitCompletion(objective)}
                    onClick={() => openCompletionModal(objective)}
                  >
                    <Send className="me-2" /> Submit for Approval
                  </Button>
                </Card.Footer>
              </Card>
            </Col>
          );
        })}
      </Row>

      {/* Completion Modal */}
      <Modal
        show={modalVisible}
        onHide={() => setModalVisible(false)}
        size="lg"
        backdrop="static"
        centered
      >
        <Form noValidate validated={validated} onSubmit={handleSubmitCompletion}>
          <Modal.Header closeButton className="bg-success text-white">
            <Modal.Title>
              <Trophy className="me-2" /> Submit Objective Completion
            </Modal.Title>
          </Modal.Header>
          <Modal.Body className="px-4">
            {selectedObjective && (
              <>
                <h4 className="mb-3">{selectedObjective.title}</h4>
                <Form.Group controlId="completionNotes" className="mb-4">
                  <Form.Label>
                    Completion Summary & Notes <span className="text-danger">*</span>
                  </Form.Label>
                  <Form.Control
                    as="textarea"
                    rows={6}
                    placeholder="Describe achievements, key challenges & notes..."
                    value={completionNotes}
                    onChange={handleCompletionNotesChange}
                    required
                    isInvalid={validated && completionNotes.trim() === ''}
                  />
                  <Form.Control.Feedback type="invalid">
                    Please provide a meaningful summary and notes.
                  </Form.Control.Feedback>
                </Form.Group>
                <Alert variant="info" className="mb-3">
                  <strong>Current Progress:</strong> {calculateOverallProgress(selectedObjective.completedKeyResults, selectedObjective.totalKeyResults)}% &nbsp;&nbsp;
                  <strong>Completed Key Results:</strong> {selectedObjective.completedKeyResults} / {selectedObjective.totalKeyResults}
                </Alert>
              </>
            )}
          </Modal.Body>
          <Modal.Footer>
            <Button
              variant="outline-secondary"
              onClick={() => setModalVisible(false)}
              disabled={submitting}
            >
              Cancel
            </Button>
            <Button
              variant="success"
              type="submit"
              disabled={submitting || completionNotes.trim() === ''}
            >
              {submitting ? (
                <>
                  <Spinner animation="border" size="sm" className="me-2" />
                  Submitting...
                </>
              ) : (
                <>
                  <Send className="me-2" /> Submit for Admin Approval
                </>
              )}
            </Button>
          </Modal.Footer>
        </Form>
      </Modal>
    </div>
  );
};

export default ObjectiveCompletion;
