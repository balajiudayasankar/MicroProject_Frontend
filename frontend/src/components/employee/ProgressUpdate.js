import React, { useState, useEffect } from 'react';
import progressService from '../../services/progressService';
import { Card, Button, Modal, Form, ProgressBar, Spinner, Badge, Row, Col, Alert } from 'react-bootstrap';
import { PlusCircle, GraphUp , CheckCircle, Clock, XCircle, FileEarmark } from 'react-bootstrap-icons';
import { toast } from 'react-toastify';
import { formatDateTime, formatProgress } from '../../utils/formatters';

const ProgressUpdate = ({ showKeyResultsOnly, showProgressOnly }) => {
  const [keyResults, setKeyResults] = useState([]);
  const [progressUpdates, setProgressUpdates] = useState([]);
  const [loading, setLoading] = useState(true);
  const [modalVisible, setModalVisible] = useState(false);
  const [selectedKR, setSelectedKR] = useState(null);
  const [formData, setFormData] = useState({ currentValue: 0, comments: '' });
  const [submitting, setSubmitting] = useState(false);

  const fetchData = async () => {
    setLoading(true);
    try {
      const [krData, progressData] = await Promise.all([
        progressService.getAssignedKeyResults(),
        progressService.getMyProgressUpdates(),
      ]);
      setKeyResults(krData);
      setProgressUpdates(progressData);
    } catch (error) {
        console.log("Error Facing: "+ error);
      toast.error('Failed to fetch data');
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchData();
  }, []);

  // Add this useEffect in ProgressUpdate.js after existing useEffect
useEffect(() => {
  // Listen for approval events from manager
  const handleProgressApproved = () => {
    fetchData();
  };

  window.addEventListener('progressApproved', handleProgressApproved);
  
  // Auto-refresh every 30 seconds
  const interval = setInterval(fetchData, 30000);
  
  return () => {
    window.removeEventListener('progressApproved', handleProgressApproved);
    clearInterval(interval);
  };
}, []);

  const openProgressModal = (keyResult) => {
    setSelectedKR(keyResult);
    setFormData({ currentValue: keyResult.currentValue, comments: '' });
    setModalVisible(true);
  };

  const handleSubmit = async (e) => {
  e.preventDefault();
  if (!selectedKR) return;

  // Validate the form data
  if (formData.currentValue < 0) {
    toast.error('Progress value cannot be negative');
    return;
  }

  if (formData.currentValue > selectedKR.targetValue) {
    toast.error('Current value cannot exceed target value');
    return;
  }

  console.log('Submitting progress update:', {
    keyResultId: selectedKR.keyResultId,
    currentValue: formData.currentValue,
    comments: formData.comments,
  });

  setSubmitting(true);
  try {
    await progressService.submitProgressUpdate({
      keyResultId: selectedKR.keyResultId,
      currentValue: parseFloat(formData.currentValue), // Ensure it's a number
      comments: formData.comments || '', // Ensure it's not null
    });
    toast.success('Progress update submitted successfully');
    fetchData();
    setModalVisible(false);
  } catch (error) {
    console.error('Submit error details:', error.response?.data);
    toast.error(error.response?.data?.message || 'Failed to submit progress update');
  } finally {
    setSubmitting(false);
  }
};


  const getStatusIcon = (status) => {
    switch (status) {
      case 'Completed': return <CheckCircle className="text-success" />;
      case 'InProgress': return <Clock className="text-warning" />;
      case 'NotStarted': return <XCircle className="text-secondary" />;
      default: return <XCircle className="text-secondary" />;
    }
  };

  const getProgressVariant = (percentage) => {
    if (percentage >= 80) return 'success';
    if (percentage >= 50) return 'warning';
    return 'danger';
  };

  const getUpdateStatusBadge = (status) => {
    const variants = {
      Pending: 'warning',
      Approved: 'success',
      Rejected: 'danger'
    };
    return <Badge bg={variants[status] || 'secondary'}>{status}</Badge>;
  };

  if (loading) {
    return (
      <div className="text-center py-5">
        <Spinner animation="border" />
        <p className="mt-2">Loading...</p>
      </div>
    );
  }

  // Show Key Results Only
  if (showKeyResultsOnly) {
    return (
      <>
        <div className="d-flex justify-content-between align-items-center mb-4">
          <h4>My Key Results</h4>
          <Badge bg="primary" pill>{keyResults.length}</Badge>
        </div>

        {keyResults.length === 0 ? (
          <Alert variant="info" className="text-center py-4">
            <GraphUp  size={48} className="mb-3 d-block mx-auto" />
            <h5>No Key Results Assigned</h5>
            <p>You don't have any key results assigned yet.</p>
          </Alert>
        ) : (
          <Row>
            {keyResults.map(kr => {
              const progress = kr.targetValue > 0 ? (kr.currentValue / kr.targetValue) * 100 : 0;
              const isOverdue = new Date() > new Date(kr.endDate) && kr.status !== 'Completed';
              
              return (
                <Col lg={6} key={kr.keyResultId} className="mb-4">
                  <Card className={`h-100 ${isOverdue ? 'border-danger' : ''}`}>
                    <Card.Header className={isOverdue ? 'bg-danger-subtle' : 'bg-light'}>
                      <div className="d-flex justify-content-between align-items-center">
                        <h6 className="mb-0">{kr.title}</h6>
                        {getStatusIcon(kr.status)}
                      </div>
                      {isOverdue && (
                        <small className="text-danger fw-bold">⚠️ OVERDUE</small>
                      )}
                    </Card.Header>
                    
                    <Card.Body>
                      <div className="mb-3">
                        <div className="d-flex justify-content-between small text-muted mb-1">
                          <span>Progress</span>
                          <span>{kr.currentValue} / {kr.targetValue} ({Math.round(progress)}%)</span>
                        </div>
                        <ProgressBar 
                          variant={getProgressVariant(progress)} 
                          now={progress} 
                          style={{ height: '10px' }}
                        />
                      </div>

                      <div className="mb-3">
                        <Row>
                          <Col>
                            <small className="text-muted">Target Type:</small>
                            <div>{kr.targetType}</div>
                          </Col>
                          <Col>
                            <small className="text-muted">Target Value:</small>
                            <div className="fw-bold">{kr.targetValue}</div>
                          </Col>
                        </Row>
                      </div>

                      <Badge bg={kr.status === 'Completed' ? 'success' : kr.status === 'InProgress' ? 'warning' : 'secondary'}>
                        {kr.status}
                      </Badge>
                    </Card.Body>
                    
                    <Card.Footer className="bg-white">
                      <Button 
                        variant="primary" 
                        size="sm" 
                        onClick={() => openProgressModal(kr)}
                        disabled={kr.status === 'Completed'}
                        className="w-100"
                      >
                        <GraphUp  className="me-2" />
                        {kr.status === 'Completed' ? 'Completed' : 'Update Progress'}
                      </Button>
                    </Card.Footer>
                  </Card>
                </Col>
              );
            })}
          </Row>
        )}

        {/* Progress Update Modal */}
        <Modal show={modalVisible} onHide={() => setModalVisible(false)} backdrop="static">
          <Modal.Header closeButton>
            <Modal.Title>Update Progress: {selectedKR?.title}</Modal.Title>
          </Modal.Header>
          <Form onSubmit={handleSubmit}>
            <Modal.Body>
              {selectedKR && (
                <Alert variant="info" className="mb-3">
                  <Row>
                    <Col>
                      <strong>Current:</strong> {selectedKR.currentValue}
                    </Col>
                    <Col>
                      <strong>Target:</strong> {selectedKR.targetValue}
                    </Col>
                    <Col>
                      <strong>Progress:</strong> {Math.round((selectedKR.currentValue / selectedKR.targetValue) * 100)}%
                    </Col>
                  </Row>
                </Alert>
              )}

              <Form.Group className="mb-3">
                <Form.Label>New Progress Value</Form.Label>
                <Form.Control
                  type="number"
                  min="0"
                  max={selectedKR?.targetValue}
                  value={formData.currentValue}
                  onChange={(e) => setFormData({ ...formData, currentValue: parseFloat(e.target.value) || 0 })}
                  required
                />
                <Form.Text className="text-muted">
                  Maximum value: {selectedKR?.targetValue}
                </Form.Text>
              </Form.Group>

              <Form.Group className="mb-3">
                <Form.Label>Comments (Optional)</Form.Label>
                <Form.Control
                  as="textarea"
                  rows={3}
                  value={formData.comments}
                  onChange={(e) => setFormData({ ...formData, comments: e.target.value })}
                  placeholder="Share any updates, challenges, or achievements..."
                />
              </Form.Group>
            </Modal.Body>
            <Modal.Footer>
              <Button variant="secondary" onClick={() => setModalVisible(false)}>
                Cancel
              </Button>
              <Button variant="primary" type="submit" disabled={submitting}>
                {submitting ? 'Submitting...' : 'Submit Update'}
              </Button>
            </Modal.Footer>
          </Form>
        </Modal>
      </>
    );
  }

  // Show Progress Updates Only
  if (showProgressOnly) {
    return (
      <>
        <div className="d-flex justify-content-between align-items-center mb-4">
          <h4>My Progress Updates</h4>
          <Badge bg="secondary" pill>{progressUpdates.length}</Badge>
        </div>

        {progressUpdates.length === 0 ? (
          <Alert variant="info" className="text-center py-4">
            <FileEarmark size={48} className="mb-3 d-block mx-auto" />
            <h5>No Progress Updates</h5>
            <p>You haven't submitted any progress updates yet.</p>
          </Alert>
        ) : (
          <Row>
            {progressUpdates.map(update => (
              <Col lg={6} key={update.progressUpdateId} className="mb-4">
                <Card className="h-100">
                  <Card.Header className="d-flex justify-content-between align-items-center">
                    <small className="text-muted">
                      Submitted: {formatDateTime(update.updateDate)}
                    </small>
                    {getUpdateStatusBadge(update.status)}
                  </Card.Header>
                  
                  <Card.Body>
                    <div className="mb-3">
                      <Row>
                        <Col>
                          <small className="text-muted">Key Result ID:</small>
                          <div className="fw-bold">{update.keyResultId}</div>
                        </Col>
                        <Col>
                          <small className="text-muted">Progress Value:</small>
                          <div className="fw-bold text-primary">{update.currentValue}</div>
                        </Col>
                      </Row>
                    </div>

                    {update.comments && (
                      <div className="mb-3">
                        <small className="text-muted d-block">Your Comments:</small>
                        <div className="bg-light p-2 rounded">
                          <small>{update.comments}</small>
                        </div>
                      </div>
                    )}

                    {update.status !== 'Pending' && (
                      <div className="border-top pt-3">
                        <small className="text-muted">
                          {update.status} by: <strong>{update.approvedBy}</strong>
                        </small>
                        {update.approvalDate && (
                          <div>
                            <small className="text-muted">
                              On: {formatDateTime(update.approvalDate)}
                            </small>
                          </div>
                        )}
                      </div>
                    )}
                  </Card.Body>
                </Card>
              </Col>
            ))}
          </Row>
        )}
      </>
    );
  }

  // Default view (both key results and progress)
  return (
    <div>
      <h4 className="mb-4">Overview</h4>
      {/* This would show both key results and progress in a combined view */}
      <Alert variant="secondary">
        Use the navigation tabs above to view Key Results or Progress Updates separately.
      </Alert>
    </div>
  );
};

export default ProgressUpdate;
