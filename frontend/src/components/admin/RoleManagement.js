import React, { useState, useEffect } from 'react';
import { Row, Col, Card, Button, Modal, Form, Badge, ListGroup, Spinner, Alert } from 'react-bootstrap';
import { PersonUp, PersonDown, PersonCircle, ShieldCheck } from 'react-bootstrap-icons';
import { toast } from 'react-toastify';
import teamManagementService from '../../services/teamManagementService';

const RoleManagement = ({ onRefresh }) => {
  const [loading, setLoading] = useState(true);
  const [promotionEligible, setPromotionEligible] = useState([]);
  const [demotionEligible, setDemotionEligible] = useState([]);
  const [showPromotionModal, setShowPromotionModal] = useState(false);
  const [showDemotionModal, setShowDemotionModal] = useState(false);
  const [selectedUser, setSelectedUser] = useState(null);
  const [notes, setNotes] = useState('');
  const [reason, setReason] = useState('');
  const [processing, setProcessing] = useState(false);

  useEffect(() => {
    fetchEligibleUsers();
  }, []);

  const fetchEligibleUsers = async () => {
    setLoading(true);
    try {
      const [promotionUsers, demotionUsers] = await Promise.all([
        teamManagementService.getPromotionEligibleEmployees(),
        teamManagementService.getDemotionEligibleManagers()
      ]);
      setPromotionEligible(promotionUsers);
      setDemotionEligible(demotionUsers);
    } catch (error) {
      console.error('Error fetching eligible users:', error);
      toast.error('Failed to load eligible users');
    } finally {
      setLoading(false);
    }
  };

  const handlePromoteUser = async () => {
    if (!selectedUser) return;

    setProcessing(true);
    try {
      await teamManagementService.promoteEmployeeToManager(selectedUser.userId, notes);
      toast.success(`${selectedUser.fullName} promoted to Manager successfully!`);
      setShowPromotionModal(false);
      setSelectedUser(null);
      setNotes('');
      await fetchEligibleUsers();
      onRefresh();
    } catch (error) {
      toast.error(error.message);
    } finally {
      setProcessing(false);
    }
  };

  const handleDemoteUser = async () => {
    if (!selectedUser) return;

    setProcessing(true);
    try {
      await teamManagementService.demoteManagerToEmployee(selectedUser.userId, reason);
      toast.success(`${selectedUser.fullName} demoted to Employee successfully.`);
      setShowDemotionModal(false);
      setSelectedUser(null);
      setReason('');
      await fetchEligibleUsers();
      onRefresh();
    } catch (error) {
      toast.error(error.message);
    } finally {
      setProcessing(false);
    }
  };

  const openPromotionModal = (user) => {
    setSelectedUser(user);
    setNotes('');
    setShowPromotionModal(true);
  };

  const openDemotionModal = (user) => {
    setSelectedUser(user);
    setReason('');
    setShowDemotionModal(true);
  };

  if (loading) {
    return (
      <div className="text-center py-5" style={{ color: '#ff6600' }}>
        <Spinner animation="border" variant="warning" />
        <p className="mt-3">Loading role management data...</p>
      </div>
    );
  }

  return (
    <>
      <Row>
        {/* Promotion Section */}
        <Col lg={6}>
          <Card className="hover-lift h-100" style={{ borderColor: '#ff6600' }}>
            <Card.Header className="bg-warning text-dark" style={{ backgroundColor: '#fff4e6', color: '#e65c00' }}>
              <h5 className="mb-0 d-flex align-items-center">
                <PersonUp className="me-2" />
                Promote to Manager ({promotionEligible.length})
              </h5>
            </Card.Header>
            <Card.Body style={{ maxHeight: '500px', overflowY: 'auto' }}>
              {promotionEligible.length === 0 ? (
                <div className="text-center py-4" style={{ color: '#ff6600' }}>
                  <ShieldCheck size={48} className="mb-3" />
                  <p className="text-muted">No employees eligible for promotion</p>
                  <small className="text-muted">All active employees are already managers!</small>
                </div>
              ) : (
                <ListGroup variant="flush">
                  {promotionEligible.map((employee) => (
                    <ListGroup.Item key={employee.userId} className="px-0 hover-lift">
                      <div className="d-flex justify-content-between align-items-center">
                        <div className="flex-grow-1">
                          <div className="d-flex align-items-center mb-1">
                            <PersonCircle size={20} className="text-warning me-2" style={{ color: '#ff6600' }} />
                            <h6 className="mb-0" style={{ color: '#e65c00' }}>{employee.fullName}</h6>
                          </div>
                          <p className="mb-1 text-muted small">{employee.email}</p>
                          <div className="d-flex gap-2">
                            {employee.departmentName && (
                              <Badge bg="light" text="dark">{employee.departmentName}</Badge>
                            )}
                            {employee.designationTitle && (
                              <Badge bg="info" style={{ backgroundColor: '#ff6600', color: '#fff' }}>{employee.designationTitle}</Badge>
                            )}
                          </div>
                        </div>
                        <Button
                          variant="warning"
                          size="sm"
                          onClick={() => openPromotionModal(employee)}
                          className="hover-lift"
                          style={{ backgroundColor: '#ff6600', borderColor: '#ff6600', color: 'white' }}
                        >
                          <PersonUp size={14} className="me-1" />
                          Promote
                        </Button>
                      </div>
                    </ListGroup.Item>
                  ))}
                </ListGroup>
              )}
            </Card.Body>
          </Card>
        </Col>

        {/* Demotion Section */}
        <Col lg={6}>
          <Card className="hover-lift h-100" style={{ borderColor: '#ff6600' }}>
            <Card.Header className="bg-warning text-dark" style={{ backgroundColor: '#fff4e6', color: '#e65c00' }}>
              <h5 className="mb-0 d-flex align-items-center">
                <PersonDown className="me-2" />
                Demote to Employee ({demotionEligible.length})
              </h5>
            </Card.Header>
            <Card.Body style={{ maxHeight: '500px', overflowY: 'auto' }}>
              {demotionEligible.length === 0 ? (
                <div className="text-center py-4" style={{ color: '#ff6600' }}>
                  <PersonCircle size={48} className="mb-3" />
                  <p className="text-muted">No managers eligible for demotion</p>
                  <small className="text-muted">All managers have active team assignments</small>
                </div>
              ) : (
                <>
                  <Alert variant="warning" className="mb-3" style={{ backgroundColor: '#fff4e6', color: '#e65c00' }}>
                    <strong>Note:</strong> Only managers with no team assignments can be demoted.
                  </Alert>
                  <ListGroup variant="flush">
                    {demotionEligible.map((manager) => (
                      <ListGroup.Item key={manager.userId} className="px-0 hover-lift">
                        <div className="d-flex justify-content-between align-items-center">
                          <div className="flex-grow-1">
                            <div className="d-flex align-items-center mb-1">
                              <PersonCircle size={20} className="text-warning me-2" style={{ color: '#ff6600' }} />
                              <h6 className="mb-0" style={{ color: '#e65c00' }}>{manager.fullName}</h6>
                            </div>
                            <p className="mb-1 text-muted small">{manager.email}</p>
                            <div className="d-flex gap-2">
                              {manager.departmentName && (
                                <Badge bg="light" text="dark">{manager.departmentName}</Badge>
                              )}
                              {manager.designationTitle && (
                                <Badge bg="info" style={{ backgroundColor: '#ff6600', color: '#fff' }}>{manager.designationTitle}</Badge>
                              )}
                              <Badge bg="success">0 Team Members</Badge>
                            </div>
                          </div>
                          <Button
                            variant="outline-warning"
                            size="sm"
                            onClick={() => openDemotionModal(manager)}
                            className="hover-lift"
                            style={{ color: '#ff6600', borderColor: '#ff6600' }}
                          >
                            <PersonDown size={14} className="me-1" />
                            Demote
                          </Button>
                        </div>
                      </ListGroup.Item>
                    ))}
                  </ListGroup>
                </>
              )}
            </Card.Body>
          </Card>
        </Col>
      </Row>

      {/* Promotion Modal */}
      <Modal show={showPromotionModal} onHide={() => setShowPromotionModal(false)} backdrop="static">
        <Modal.Header closeButton className="bg-warning text-white" style={{ backgroundColor: '#ff6600' }}>
          <Modal.Title>
            <PersonUp className="me-2" />
            Promote to Manager
          </Modal.Title>
        </Modal.Header>
        <Modal.Body>
          {selectedUser && (
            <>
              <div className="text-center mb-4">
                <PersonCircle size={64} className="text-warning mb-3" style={{ color: '#ff6600' }} />
                <h5>{selectedUser.fullName}</h5>
                <p className="text-muted">{selectedUser.email}</p>
              </div>

              <Alert variant="warning" style={{ backgroundColor: '#fff4e6', color: '#e65c00' }}>
                <strong>Promotion Benefits:</strong>
                <ul className="mb-0 mt-2">
                  <li>Team management capabilities</li>
                  <li>Objective creation and assignment</li>
                  <li>Progress review and approval authority</li>
                  <li>Enhanced system permissions</li>
                </ul>
              </Alert>

              <Form.Group className="mb-3">
                <Form.Label>Promotion Notes (Optional)</Form.Label>
                <Form.Control
                  as="textarea"
                  rows={3}
                  value={notes}
                  onChange={(e) => setNotes(e.target.value)}
                  placeholder="Add any notes about this promotion..."
                />
              </Form.Group>
            </>
          )}
        </Modal.Body>
        <Modal.Footer>
          <Button variant="outline-secondary" onClick={() => setShowPromotionModal(false)} disabled={processing}>
            Cancel
          </Button>
          <Button variant="warning" onClick={handlePromoteUser} disabled={processing} style={{ color: '#fff' }}>
            {processing ? (
              <>
                <span className="spinner-border spinner-border-sm me-2" />
                Promoting...
              </>
            ) : (
              <>
                <PersonUp className="me-2" />
                Confirm Promotion
              </>
            )}
          </Button>
        </Modal.Footer>
      </Modal>

      {/* Demotion Modal */}
      <Modal show={showDemotionModal} onHide={() => setShowDemotionModal(false)} backdrop="static">
        <Modal.Header closeButton className="bg-warning text-dark" style={{ backgroundColor: '#ffbb33' }}>
          <Modal.Title>
            <PersonDown className="me-2" />
            Demote to Employee
          </Modal.Title>
        </Modal.Header>
        <Modal.Body>
          {selectedUser && (
            <>
              <div className="text-center mb-4">
                <PersonCircle size={64} className="text-warning mb-3" style={{ color: '#ff6600' }} />
                <h5>{selectedUser.fullName}</h5>
                <p className="text-muted">{selectedUser.email}</p>
              </div>

              <Alert variant="warning" style={{ backgroundColor: '#fff4e6', color: '#e65c00' }}>
                <strong>Demotion Effects:</strong>
                <ul className="mb-0 mt-2">
                  <li>Loss of team management privileges</li>
                  <li>No objective creation capabilities</li>
                  <li>Reduced system permissions</li>
                  <li>Will become a regular employee</li>
                </ul>
              </Alert>

              <Form.Group className="mb-3">
                <Form.Label>Reason for Demotion <span className="text-danger">*</span></Form.Label>
                <Form.Control
                  as="textarea"
                  rows={3}
                  value={reason}
                  onChange={(e) => setReason(e.target.value)}
                  placeholder="Please provide a reason for this demotion..."
                  required
                />
              </Form.Group>
            </>
          )}
        </Modal.Body>
        <Modal.Footer>
          <Button variant="outline-secondary" onClick={() => setShowDemotionModal(false)} disabled={processing}>
            Cancel
          </Button>
          <Button
            variant="warning"
            onClick={handleDemoteUser}
            disabled={processing || !reason.trim()}
            style={{ color: '#fff' }}
          >
            {processing ? (
              <>
                <span className="spinner-border spinner-border-sm me-2" />
                Demoting...
              </>
            ) : (
              <>
                <PersonDown className="me-2" />
                Confirm Demotion
              </>
            )}
          </Button>
        </Modal.Footer>
      </Modal>
    </>
  );
};

export default RoleManagement;
