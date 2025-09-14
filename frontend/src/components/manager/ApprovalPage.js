import React, { useState, useEffect } from 'react';
import progressService from '../../services/progressService';
import { Card, Button, Modal, Form, Spinner, Badge, Row, Col, Alert } from 'react-bootstrap';
import { CheckCircle, XCircle, Clock, FileEarmark, Person } from 'react-bootstrap-icons';
import { toast } from 'react-toastify';
import { formatDateTime } from '../../utils/formatters';

const ApprovalPage = () => {
  const [pendingUpdates, setPendingUpdates] = useState([]);
  const [loading, setLoading] = useState(true);
  const [modalVisible, setModalVisible] = useState(false);
  const [selectedUpdate, setSelectedUpdate] = useState(null);
  const [actionType, setActionType] = useState('approve');
  const [comments, setComments] = useState('');
  const [processing, setProcessing] = useState(false);

  const fetchPendingUpdates = async () => {
    try {
      const data = await progressService.getPendingApprovals();
      setPendingUpdates(data);
    } catch (error) {
      toast.error('Failed to fetch pending updates');
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchPendingUpdates();
    
    // Auto-refresh every 30 seconds
    const interval = setInterval(fetchPendingUpdates, 30000);
    return () => clearInterval(interval);
  }, []);

  const openActionModal = (update, action) => {
    setSelectedUpdate(update);
    setActionType(action);
    setComments('');
    setModalVisible(true);
  };

 const handleAction = async (e) => {
  e.preventDefault();
  if (!selectedUpdate) return;

  setProcessing(true);
  try {
    if (actionType === 'approve') {
      await progressService.approveProgressUpdate(selectedUpdate.progressUpdateId, comments);
      toast.success('Progress update approved');
    } else {
      if (!comments.trim()) {
        toast.error('Comments are required for rejection');
        return;
      }
      await progressService.rejectProgressUpdate(selectedUpdate.progressUpdateId, comments);
      toast.success('Progress update rejected');
    }
    
    fetchPendingUpdates();
    setModalVisible(false);
    
  } catch (error) {
    // Handle business logic errors
    if (error.message && error.message.includes('exceed')) {
      toast.error(error.message);
    } else {
      toast.error(`Failed to ${actionType} progress update`);
    }
  } finally {
    setProcessing(false);
  }
};


  // Rest of the component remains the same...
  // (Include the existing JSX from previous ApprovalPage.js)
  
  if (loading) {
    return (
      <div className="text-center py-5">
        <Spinner animation="border" />
        <p className="mt-2">Loading pending approvals...</p>
      </div>
    );
  }

  return (
    <>
      <div className="d-flex justify-content-between align-items-center mb-4">
        <div>
          <h4>Pending Approvals</h4>
          <p className="text-muted mb-0">
            {pendingUpdates.length} update{pendingUpdates.length !== 1 ? 's' : ''} waiting for your review
          </p>
        </div>
        <div className="d-flex gap-2">
          <Badge bg="warning" pill className="fs-6">
            {pendingUpdates.length}
          </Badge>
          <Button variant="outline-secondary" size="sm" onClick={fetchPendingUpdates}>
            Refresh
          </Button>
        </div>
      </div>

      {pendingUpdates.length === 0 ? (
        <Alert variant="info" className="text-center py-4">
          <CheckCircle size={48} className="mb-3 d-block mx-auto" />
          <h5>All caught up!</h5>
          <p className="mb-0">No pending approvals at the moment.</p>
        </Alert>
      ) : (
        <Row>
          {pendingUpdates.map(update => (
            <Col lg={6} key={update.progressUpdateId} className="mb-4">
              <Card className="h-100 shadow-sm">
                <Card.Header className="bg-light">
                  <div className="d-flex justify-content-between align-items-center">
                    <div className="d-flex align-items-center">
                      <Person className="me-2 text-primary" />
                      <strong>{update.updatedBy}</strong>
                    </div>
                    <Badge bg="warning" className="d-flex align-items-center">
                      <Clock className="me-1" size={12} />
                      Pending
                    </Badge>
                  </div>
                </Card.Header>
                
                <Card.Body>
                  <div className="mb-3">
                    <h6 className="text-primary mb-1">Progress Update Details</h6>
                    <p className="small text-muted mb-0">
                      Submitted: {formatDateTime(update.updateDate)}
                    </p>
                  </div>

                  <div className="mb-3">
                    <Row>
                      <Col>
                        <span className="small text-muted">Current Value:</span>
                        <div className="fw-bold fs-5 text-primary">{update.currentValue}</div>
                      </Col>
                      <Col>
                        <span className="small text-muted">Key Result ID:</span>
                        <div className="fw-bold">{update.keyResultId}</div>
                      </Col>
                    </Row>
                  </div>

                  {update.comments && (
                    <div className="mb-3">
                      <div className="d-flex align-items-center mb-1">
                        <FileEarmark className="me-1 text-muted" size={14} />
                        <span className="small text-muted">Comments:</span>
                      </div>
                      <div className="bg-light p-2 rounded">
                        <small>{update.comments}</small>
                      </div>
                    </div>
                  )}
                </Card.Body>

                <Card.Footer className="bg-white border-top-0">
                  <div className="d-flex gap-2">
                    <Button
                      variant="success"
                      size="sm"
                      onClick={() => openActionModal(update, 'approve')}
                      className="flex-fill d-flex align-items-center justify-content-center"
                    >
                      <CheckCircle className="me-1" size={16} />
                      Approve
                    </Button>
                    <Button
                      variant="danger"
                      size="sm"
                      onClick={() => openActionModal(update, 'reject')}
                      className="flex-fill d-flex align-items-center justify-content-center"
                    >
                      <XCircle className="me-1" size={16} />
                      Reject
                    </Button>
                  </div>
                </Card.Footer>
              </Card>
            </Col>
          ))}
        </Row>
      )}

      {/* Modal remains the same... */}
      <Modal show={modalVisible} onHide={() => setModalVisible(false)} backdrop="static">
        <Modal.Header closeButton>
          <Modal.Title>
            {actionType === 'approve' ? 'Approve' : 'Reject'} Progress Update
          </Modal.Title>
        </Modal.Header>
        <Form onSubmit={handleAction}>
          <Modal.Body>
            {selectedUpdate && (
              <Alert variant={actionType === 'approve' ? 'success' : 'danger'} className="mb-3">
                <strong>Action:</strong> You are about to {actionType} this progress update
                <hr className="my-2" />
                <div className="small">
                  <div><strong>Employee:</strong> {selectedUpdate.updatedBy}</div>
                  <div><strong>Value:</strong> {selectedUpdate.currentValue}</div>
                  <div><strong>Submitted:</strong> {formatDateTime(selectedUpdate.updateDate)}</div>
                </div>
              </Alert>
            )}

            <Form.Group>
              <Form.Label>
                {actionType === 'approve' ? 'Comments (Optional)' : 'Reason for Rejection (Required)'}
              </Form.Label>
              <Form.Control
                as="textarea"
                rows={3}
                value={comments}
                onChange={(e) => setComments(e.target.value)}
                placeholder={
                  actionType === 'approve' 
                    ? 'Add any feedback or comments...' 
                    : 'Please explain why this update is being rejected...'
                }
                required={actionType === 'reject'}
              />
            </Form.Group>
          </Modal.Body>
          <Modal.Footer>
            <Button variant="secondary" onClick={() => setModalVisible(false)}>
              Cancel
            </Button>
            <Button 
              variant={actionType === 'approve' ? 'success' : 'danger'} 
              type="submit"
              disabled={processing}
            >
              {processing ? 'Processing...' : (actionType === 'approve' ? 'Approve' : 'Reject')}
            </Button>
          </Modal.Footer>
        </Form>
      </Modal>
    </>
  );
};

export default ApprovalPage;
