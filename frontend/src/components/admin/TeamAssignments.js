import React, { useState, useEffect } from 'react';
import { Row, Col, Card, Button, Modal, Form, Badge, ListGroup, Spinner } from 'react-bootstrap';
import { PersonPlus, People, ArrowRight, PersonDash } from 'react-bootstrap-icons';
import { toast } from 'react-toastify';
import teamManagementService from '../../services/teamManagementService';

const TeamAssignments = ({ teamData, onRefresh }) => {
  const [showAssignModal, setShowAssignModal] = useState(false);
  const [showReassignModal, setShowReassignModal] = useState(false);
  const [selectedManager, setSelectedManager] = useState('');
  const [selectedEmployees, setSelectedEmployees] = useState([]);
  const [assignmentNotes, setAssignmentNotes] = useState('');
  const [unassignedEmployees, setUnassignedEmployees] = useState([]);
  const [processing, setProcessing] = useState(false);
  const [reassignEmployee, setReassignEmployee] = useState(null);
  const [fromManager, setFromManager] = useState('');
  const [toManager, setToManager] = useState('');
  const [reassignNotes, setReassignNotes] = useState('');

  useEffect(() => {
    if (teamData) {
      setUnassignedEmployees(teamData?.overview?.unassignedEmployeesList || []);
    }
  }, [teamData]);

  const handleOpenAssignModal = () => {
    setSelectedManager('');
    setSelectedEmployees([]);
    setAssignmentNotes('');
    setShowAssignModal(true);
  };

  const handleEmployeeSelection = (employeeId, isSelected) => {
    if (isSelected) {
      setSelectedEmployees(prev => [...prev, employeeId]);
    } else {
      setSelectedEmployees(prev => prev.filter(id => id !== employeeId));
    }
  };

  const handleBulkAssignment = async () => {
    if (!selectedManager || selectedEmployees.length === 0) {
      toast.warning('Please select a manager and at least one employee');
      return;
    }

    setProcessing(true);
    try {
      await teamManagementService.assignEmployeesToManager(
        parseInt(selectedManager),
        selectedEmployees,
        assignmentNotes
      );
      toast.success(`Successfully assigned ${selectedEmployees.length} employee(s) to manager!`);
      setShowAssignModal(false);
      setSelectedManager('');
      setSelectedEmployees([]);
      setAssignmentNotes('');
      onRefresh();
    } catch (error) {
      toast.error(error.message);
    } finally {
      setProcessing(false);
    }
  };

  const handleOpenReassignModal = (employee, currentManager) => {
    setReassignEmployee(employee);
    setFromManager(currentManager.userId);
    setToManager('');
    setReassignNotes('');
    setShowReassignModal(true);
  };

  const handleReassignment = async () => {
    if (!reassignEmployee || !fromManager || !toManager) {
      toast.warning('Please select all required fields');
      return;
    }
    if (fromManager === toManager) {
      toast.warning('Source and destination managers cannot be the same');
      return;
    }
    setProcessing(true);
    try {
      await teamManagementService.reassignEmployee(
        reassignEmployee.userId,
        parseInt(fromManager),
        parseInt(toManager),
        reassignNotes
      );
      toast.success(`${reassignEmployee.fullName} reassigned successfully!`);
      setShowReassignModal(false);
      setReassignEmployee(null);
      setFromManager('');
      setToManager('');
      setReassignNotes('');
      onRefresh();
    } catch (error) {
      toast.error(error.message);
    } finally {
      setProcessing(false);
    }
  };

  if (!teamData) {
    return (
      <div className="text-center py-5" style={{ color: '#ff6600' }}>
        <Spinner animation="border" variant="warning" />
        <p className="mt-3">Loading team assignments...</p>
      </div>
    );
  }

  return (
    <>
      <Row>
        {/* Bulk Assignment Section */}
        <Col lg={4}>
          <Card className="hover-lift h-100" style={{ borderLeft: '5px solid #ff6600' }}>
            <Card.Header className="bg-warning text-dark" style={{ backgroundColor: '#fff4e6' }}>
              <h5 className="mb-0 d-flex align-items-center">
                <PersonPlus className="me-2" />
                Assignment Actions
              </h5>
            </Card.Header>
            <Card.Body className="text-center">
              <div className="mb-4">
                <PersonPlus size={48} className="mb-3" style={{ color: '#ff6600' }} />
                <h6>Bulk Assignment</h6>
                <p className="text-muted">Assign multiple employees to a manager at once</p>
              </div>

              <div className="d-grid gap-2">
                <Button
                  variant="warning"
                  onClick={handleOpenAssignModal}
                  disabled={unassignedEmployees.length === 0 || (teamData?.overview?.totalManagers === 0)}
                  style={{ color: '#fff' }}
                  className="hover-lift"
                >
                  <PersonPlus className="me-2" />
                  Bulk Assign Employees
                </Button>

                <hr />

                <div className="text-start" style={{ color: '#804d00' }}>
                  <h6>Quick Stats:</h6>
                  <ul className="mb-0">
                    <li><Badge bg="warning" className="text-dark">{unassignedEmployees.length}</Badge> Unassigned Employees</li>
                    <li><Badge bg="warning" className="text-dark">{teamData?.overview?.totalManagers}</Badge> Available Managers</li>
                    <li><Badge bg="warning" className="text-dark">{teamData?.statistics?.assignedEmployees}</Badge> Currently Assigned</li>
                  </ul>
                </div>
              </div>
            </Card.Body>
          </Card>
        </Col>

        {/* Current Assignments Section */}
        <Col lg={8}>
          <Card className="hover-lift" style={{ borderLeft: '5px solid #ff6600' }}>
            <Card.Header className="bg-warning text-dark" style={{ backgroundColor: '#fff4e6' }}>
              <h5 className="mb-0 d-flex align-items-center">
                <People className="me-2" />
                Current Team Assignments
              </h5>
              <Badge bg="warning" className="text-dark">{teamData?.statistics?.assignedEmployees} Assigned</Badge>
            </Card.Header>
            <Card.Body style={{ maxHeight: 600, overflowY: 'auto' }}>
              {teamData?.overview?.managers.length === 0 ? (
                <div className="text-center" style={{ color: '#ff6600' }}>
                  <People size={48} className="mb-3" />
                  <p>No team assignments found</p>
                </div>
              ) : (
                teamData.overview.managers.map((manager) => (
                  <Card key={manager.userId} className="mb-3" style={{ borderLeft: '5px solid #ff6600' }}>
                    <Card.Body>
                      <div className="d-flex justify-content-between align-items-center mb-2">
                        <h6 style={{ color: '#e07a1f' }}>{manager.fullName}</h6>
                        <Badge bg="warning" className="text-dark">{manager.totalEmployees} members</Badge>
                      </div>

                      {manager.teamMembers?.length === 0 ? (
                        <p style={{ color: '#804d00' }}>No team members assigned</p>
                      ) : (
                        <Row>
                          {manager.teamMembers.map((employee) => (
                            <Col key={employee.userId} md={6} className="mb-2">
                              <div
                                className="d-flex justify-content-between align-items-center p-2 bg-light rounded hover-lift"
                                style={{ cursor: 'default' }}
                              >
                                <div>
                                  <strong>{employee.fullName}</strong>
                                  <br />
                                  <small>{employee.email}</small>
                                </div>
                                <Button
                                  variant="outline-warning"
                                  size="sm"
                                  onClick={() => handleOpenReassignModal(employee, manager)}
                                  style={{ color: '#ff6600', borderColor: '#ff6600' }}
                                >
                                  <ArrowRight size={12} />
                                </Button>
                              </div>
                            </Col>
                          ))}
                        </Row>
                      )}
                    </Card.Body>
                  </Card>
                ))
              )}
            </Card.Body>
          </Card>
        </Col>
      </Row>

      {/* Bulk Assignment Modal */}
      <Modal show={showAssignModal} onHide={() => setShowAssignModal(false)} backdrop="static" size="lg" centered>
        <Modal.Header className="bg-warning" closeButton>
          <Modal.Title className="text-white">
            <PersonPlus className="me-2" />
            Bulk Assign Employees
          </Modal.Title>
        </Modal.Header>
        <Modal.Body>
          <Form>
            <Row>
              <Col md={6}>
                <Form.Group className="mb-3">
                  <Form.Label>Select Manager <span className="text-danger">*</span></Form.Label>
                  <Form.Select
                    value={selectedManager}
                    onChange={(e) => setSelectedManager(e.target.value)}
                    required
                  >
                    <option value="">Choose a manager...</option>
                    {teamData?.overview?.managers.map((manager) => (
                      <option key={manager.userId} value={manager.userId}>
                        {manager.fullName} ({manager.totalEmployees} members)
                      </option>
                    ))}
                  </Form.Select>
                </Form.Group>
              </Col>
              <Col md={6}>
                <Form.Group className="mb-3">
                  <Form.Label>Assignment Notes</Form.Label>
                  <Form.Control
                    as="textarea"
                    rows={3}
                    value={assignmentNotes}
                    onChange={(e) => setAssignmentNotes(e.target.value)}
                    placeholder="Add notes about the assignment"
                  />
                </Form.Group>
              </Col>
            </Row>

            <Form.Group className="mb-3">
              <Form.Label>Employees <span className="text-danger">*</span></Form.Label>
              <div
                style={{
                  maxHeight: 300,
                  overflowY: 'auto',
                  border: '1px solid #ddd',
                  borderRadius: 5,
                  padding: 10,
                }}
              >
                {unassignedEmployees?.length === 0 ? (
                  <p className="text-center text-muted">No unassigned employees available</p>
                ) : (
                  unassignedEmployees.map(employee => (
                    <Form.Check
                      key={employee.userId}
                      type="checkbox"
                      id={`employee-${employee.userId}`}
                      label={
                        <>
                          <strong>{employee.fullName}</strong> - {employee.email}
                          {employee.departmentName && (
                            <Badge bg="warning" className="ms-2" style={{ color: '#5c3d00' }}>
                              {employee.departmentName}
                            </Badge>
                          )}
                        </>
                      }
                      checked={selectedEmployees.includes(employee.userId)}
                      onChange={e => handleEmployeeSelection(employee.userId, e.target.checked)}
                      className="mb-2"
                    />
                  ))
                )}
              </div>
            </Form.Group>
          </Form>
        </Modal.Body>
        <Modal.Footer>
          <Button variant="secondary" onClick={() => setShowAssignModal(false)} disabled={processing}>
            Cancel
          </Button>
          <Button variant="warning" onClick={handleBulkAssignment} disabled={processing || !selectedManager || selectedEmployees.length === 0} style={{ color: '#fff' }}>
            {processing ? (
              <>
                <Spinner animation="border" size="sm" className="me-2" />
                Assigning...
              </>
            ) : (
              <>
                <PersonPlus className="me-2" />
                Assign Employees
              </>
            )}
          </Button>
        </Modal.Footer>
      </Modal>

      {/* Reassignment Modal */}
      <Modal show={showReassignModal} onHide={() => setShowReassignModal(false)} backdrop="static" centered>
        <Modal.Header className="bg-warning" closeButton>
          <Modal.Title className="text-white">
            <ArrowRight className="me-2" />
            Reassign Employee
          </Modal.Title>
        </Modal.Header>
        <Modal.Body>
          {reassignEmployee && (
            <>
              <div className="text-center mb-4">
                <PersonDash size={48} className="mb-3" style={{ color: '#ff6600' }} />
                <h5>{reassignEmployee.fullName}</h5>
                <p>{reassignEmployee.email}</p>
              </div>

              <Form>
                <Row>
                  <Col md={6}>
                    <Form.Group className="mb-3">
                      <Form.Label>From Manager</Form.Label>
                      <Form.Select value={fromManager} disabled>
                        {teamData?.overview?.managers.map(manager => (
                          <option key={manager.userId} value={manager.userId}>
                            {manager.fullName}
                          </option>
                        ))}
                      </Form.Select>
                    </Form.Group>
                  </Col>
                  <Col md={6}>
                    <Form.Group className="mb-3">
                      <Form.Label>To Manager <span className="text-danger">*</span></Form.Label>
                      <Form.Select value={toManager} onChange={e => setToManager(e.target.value)} required>
                        <option value="">Choose a manager...</option>
                        {teamData?.overview?.managers.filter(manager => manager.userId !== fromManager).map(manager => (
                          <option key={manager.userId} value={manager.userId}>
                            {manager.fullName} ({manager.totalEmployees} members)
                          </option>
                        ))}
                      </Form.Select>
                    </Form.Group>
                  </Col>
                </Row>

                <Form.Group className="mb-3">
                  <Form.Label>Reassignment Notes</Form.Label>
                  <Form.Control as="textarea" rows={3} value={reassignNotes} onChange={e => setReassignNotes(e.target.value)} />
                </Form.Group>
              </Form>
            </>
          )}
        </Modal.Body>
        <Modal.Footer>
          <Button variant="secondary" onClick={() => setShowReassignModal(false)} disabled={processing}>
            Cancel
          </Button>
          <Button variant="warning" onClick={handleReassignment} disabled={processing || !toManager} style={{ color: '#fff' }}>
            {processing ? (
              <>
                <Spinner animation="border" size="sm" className="me-2" />
                Reassigning...
              </>
            ) : (
              <>
                <ArrowRight className="me-2" />
                Reassign Employee
              </>
            )}
          </Button>
        </Modal.Footer>
      </Modal>
    </>
  );
};

export default TeamAssignments;
