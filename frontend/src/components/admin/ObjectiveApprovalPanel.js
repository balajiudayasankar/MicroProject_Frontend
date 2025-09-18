import React, { useState, useEffect } from 'react';
import adminService from '../../services/adminService';
import { Card, Button, Modal, Form, Badge, Row, Col, ProgressBar, Spinner, Alert } from 'react-bootstrap';
import { toast } from 'react-toastify';
import { formatDateTime, formatDate } from '../../utils/formatters';

const ObjectiveApprovalPanel = () => {
  const [pendingCompletions, setPendingCompletions] = useState([]);
  const [loading, setLoading] = useState(true);
  const [modalVisible, setModalVisible] = useState(false);
  const [selectedCompletion, setSelectedCompletion] = useState(null);
  const [actionType, setActionType] = useState('approve');
  const [adminComments, setAdminComments] = useState('');
  const [processing, setProcessing] = useState(false);
  const [error, setError] = useState(null);

  const fetchPendingCompletions = async () => {
    setLoading(true);
    setError(null);
    try {
      const data = await adminService.getPendingObjectives();
      setPendingCompletions(data);
    } catch (error) {
      console.error('Failed to fetch pending completions:', error);
      setError('Failed to fetch pending completions. Please try again.');
      toast.error('Failed to fetch pending completions');
      setPendingCompletions([]);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchPendingCompletions();
    const interval = setInterval(fetchPendingCompletions, 30000);
    return () => clearInterval(interval);
  }, []);

  const openActionModal = (completion, action) => {
    setSelectedCompletion(completion);
    setActionType(action);
    setAdminComments('');
    setModalVisible(true);
  };

  const handleAction = async (e) => {
    e.preventDefault();
    if (!selectedCompletion) return;

    if (actionType === 'reject' && !adminComments.trim()) {
      toast.error('Comments are required for rejection');
      return;
    }

    setProcessing(true);
    try {
      const approvalPayload = {
        IsApproved: actionType === 'approve',
        ApprovalNotes: adminComments.trim()
      };

      await adminService.approveManagerCompletion(
        selectedCompletion.objectiveId,
        approvalPayload
      );

      toast.success(
        actionType === 'approve'
          ? 'Objective completion approved successfully!'
          : 'Objective completion rejected successfully.'
      );

      fetchPendingCompletions();
      setModalVisible(false);
      setSelectedCompletion(null);
      setAdminComments('');
    } catch (error) {
      console.error('Action failed:', error);
      const errorMessage = error.response?.data?.message || error.message || 'Action failed';
      toast.error(`Failed to ${actionType} completion: ${errorMessage}`);
    } finally {
      setProcessing(false);
    }
  };

  const getProgressVariant = (percentage) => {
    if (percentage >= 90) return 'success'; // green
    if (percentage >= 75) return 'warning'; // yellow/orange
    return 'danger'; // red
  };

  if (loading) {
    return (
      <div className="text-center py-5" style={{ color: '#ff6600' }}>
        <Spinner animation="border" />
        <p className="mt-2">Loading pending completions...</p>
      </div>
    );
  }

  if (error) {
    return (
      <Alert variant="danger" className="text-center">
        <h5>Error Loading Pending Completions</h5>
        <p>{error}</p>
        <Button variant="outline-danger" onClick={fetchPendingCompletions}>
          Try Again
        </Button>
      </Alert>
    );
  }

  return (
    <>
      <div className="d-flex justify-content-between align-items-center mb-4 flex-wrap">
        <div>
          <h4 style={{ color: '#e65c00', fontWeight: '700' }}>Objective Completion Approvals</h4>
          <p className="text-muted mb-0">
            {pendingCompletions.length} completion{pendingCompletions.length !== 1 ? 's' : ''} pending your approval
          </p>
        </div>
        <div className="d-flex gap-2 align-items-center">
          <Badge bg="warning" pill className="fs-6" style={{ color: '#663c00' }}>
            {pendingCompletions.length}
          </Badge>
          <Button 
            variant="outline-warning" 
            size="sm" 
            onClick={fetchPendingCompletions}
            style={{ borderColor: '#ff6600', color: '#ff6600' }}
          >
            Refresh
          </Button>
        </div>
      </div>

      {pendingCompletions.length === 0 ? (
        <Alert 
          variant="info" 
          className="text-center py-4" 
          style={{ color: '#ff6600', backgroundColor: '#fff4e6' }}
        >
          <h5>All completions reviewed!</h5>
          <p className="mb-0">No pending objective completions require your approval at the moment.</p>
        </Alert>
      ) : (
        <Row>
          {pendingCompletions.map(completion => (
            <Col lg={6} key={completion.objectiveId} className="mb-4">
              <Card className="h-100 shadow-sm hover-lift" style={{ borderTop: '4px solid #ff6600' }}>
                <Card.Header className="bg-warning bg-opacity-10" style={{ color: '#7a5200' }}>
                  <div className="d-flex justify-content-between align-items-center">
                    <div>
                      <strong>{completion.objectiveTitle}</strong>
                      <div className="small text-muted mt-1" style={{ color: '#804000' }}>
                        Manager: {completion.managerName}
                      </div>
                    </div>
                    <Badge bg="warning" className="d-flex align-items-center" style={{ color: '#663c00' }}>
                      Pending
                    </Badge>
                  </div>
                </Card.Header>

                <Card.Body>
                  <div className="mb-3">
                    <div className="d-flex justify-content-between align-items-center mb-2">
                      <h6 className="text-primary mb-0" style={{ color: '#ff6600' }}>Completion Progress</h6>
                      <span className="fw-bold text-success" style={{ color: '#228B22' }}>
                        {Math.round(completion.completionPercentage)}%
                      </span>
                    </div>
                    <ProgressBar
                      now={completion.completionPercentage}
                      variant={getProgressVariant(completion.completionPercentage)}
                      style={{ height: '8px' }}
                      className="mb-2"
                    />
                    <small className="text-muted" style={{ color: '#805500' }}>
                      {completion.completedKeyResults} of {completion.totalKeyResults} key results completed
                    </small>
                  </div>

                  <div className="mb-3">
                    <Row>
                      <Col>
                        <div className="text-center p-2 bg-success bg-opacity-10 rounded" style={{ color: '#228B22' }}>
                          <div className="fw-bold">{completion.completedKeyResults}</div>
                          <small className="text-muted">Completed</small>
                        </div>
                      </Col>
                      <Col>
                        <div className="text-center p-2 bg-primary bg-opacity-10 rounded" style={{ color: '#007bff' }}>
                          <div className="fw-bold">{completion.totalKeyResults}</div>
                          <small className="text-muted">Total KRs</small>
                        </div>
                      </Col>
                    </Row>
                  </div>

                  <div className="mb-3">
                    <div className="mb-1 text-muted" style={{ color: '#665533' }}>
                      <small>Submitted:</small>
                    </div>
                    <div className="small">{completion.submittedDate ? formatDateTime(completion.submittedDate) : formatDateTime(completion.createdAt)}</div>
                  </div>

                  <div className="mb-3">
                    <div className="mb-1 text-muted" style={{ color: '#665533' }}>
                      <small>Objective Period:</small>
                    </div>
                    <div className="small">
                      {(completion.startDate && completion.endDate) ? `${formatDate(completion.startDate)} - ${formatDate(completion.endDate)}` : '-'}
                    </div>
                  </div>

                  {completion.completionNotes && (
                    <div className="mb-3">
                      <Form.Label>Manager Notes:</Form.Label>
                      <div className="bg-light p-2 rounded" style={{ minHeight: 48 }}>
                        <small>{completion.completionNotes}</small>
                      </div>
                    </div>
                  )}
                </Card.Body>

                <Card.Footer className="bg-white border-top-0">
                  <div className="d-flex gap-2">
                    <Button
                      variant="success"
                      size="sm"
                      onClick={() => openActionModal(completion, 'approve')}
                      className="flex-fill"
                      style={{ backgroundColor: '#ff6600', borderColor: '#ff6600' }}
                    >
                      Approve Completion
                    </Button>
                    <Button
                      variant="danger"
                      size="sm"
                      onClick={() => openActionModal(completion, 'reject')}
                      className="flex-fill"
                    >
                      Reject
                    </Button>
                  </div>
                </Card.Footer>
              </Card>
            </Col>
          ))}
        </Row>
      )}

      {/* Action Modal */}
      <Modal show={modalVisible} onHide={() => setModalVisible(false)} backdrop="static" size="lg" centered>
        <Modal.Header closeButton className={actionType === 'approve' ? 'bg-success text-white' : 'bg-danger text-white'}>
          <Modal.Title>
            {actionType === 'approve' ? 'Approve Objective Completion' : 'Reject Objective Completion'}
          </Modal.Title>
        </Modal.Header>
        <Form onSubmit={handleAction}>
          <Modal.Body>
            {selectedCompletion && (
              <>
                <div className="text-center mb-4">
                  <h5>{selectedCompletion.objectiveTitle}</h5>
                  <p className="text-muted">
                    Manager: {selectedCompletion.managerName} • {Math.round(selectedCompletion.completionPercentage)}% Complete
                  </p>
                </div>

                <Alert variant={actionType === 'approve' ? 'success' : 'danger'} className="mb-3">
                  <div className="small" style={{ whiteSpace: 'pre-wrap', lineHeight: 1.4 }}>
                    <div><strong>Objective:</strong> {selectedCompletion.objectiveTitle}</div>
                    <div><strong>Manager:</strong> {selectedCompletion.managerName}</div>
                    <div><strong>Completion:</strong> {Math.round(selectedCompletion.completionPercentage)}%</div>
                    <div><strong>Key Results:</strong> {selectedCompletion.completedKeyResults} of {selectedCompletion.totalKeyResults} completed</div>
                    <div><strong>Submitted:</strong> {formatDateTime(selectedCompletion.submittedDate)}</div>
                  </div>
                </Alert>

                {selectedCompletion.completionNotes && (
                  <div className="mb-3">
                    <Form.Label>Manager's Completion Notes:</Form.Label>
                    <div className="bg-light p-3 rounded border" style={{ minHeight: 72 }}>
                      <small>{selectedCompletion.completionNotes}</small>
                    </div>
                  </div>
                )}

                <Form.Group className="mb-3">
                  <Form.Label>
                    {actionType === 'approve'
                      ? 'Admin Approval Comments (Optional)'
                      : 'Rejection Reason (Required)'}
                  </Form.Label>
                  <Form.Control
                    as="textarea"
                    rows={4}
                    value={adminComments}
                    onChange={(e) => setAdminComments(e.target.value)}
                    placeholder={
                      actionType === 'approve'
                        ? 'Add congratulations, feedback, or next steps...'
                        : 'Please explain why this completion is being rejected and what needs to be improved...'
                    }
                    required={actionType === 'reject'}
                  />
                  <Form.Text className="text-muted">
                    {actionType === 'approve'
                      ? 'These comments will be sent to the manager along with the approval notification.'
                      : 'The manager will receive this feedback to understand what needs to be addressed.'}
                  </Form.Text>
                </Form.Group>
              </>
            )}
          </Modal.Body>
          <Modal.Footer>
            <Button variant="secondary" onClick={() => setModalVisible(false)} disabled={processing}>
              Cancel
            </Button>
            <Button
              variant={actionType === 'approve' ? 'success' : 'danger'}
              type="submit"
              disabled={processing || (actionType === 'reject' && !adminComments.trim())}
            >
              {processing ? 'Processing...' : actionType === 'approve' ? 'Approve Completion' : 'Reject Completion'}
            </Button>
          </Modal.Footer>
        </Form>
      </Modal>
    </>
  );
};

export default ObjectiveApprovalPanel;
