import React, { useState } from 'react';
import { Row, Col, Card, Button, Badge, ListGroup, Modal, Spinner } from 'react-bootstrap';
import { PersonCircle, People, PersonPlus, Envelope, Calendar3 } from 'react-bootstrap-icons';
import { toast } from 'react-toastify';
import teamManagementService from '../../services/teamManagementService';

const TeamOverview = ({ teamData, onRefresh }) => {
  const [showEmployeeModal, setShowEmployeeModal] = useState(false);
  const [selectedManager, setSelectedManager] = useState(null);
  const [managerEmployees, setManagerEmployees] = useState([]);
  const [loadingEmployees, setLoadingEmployees] = useState(false);

  const handleViewEmployees = async (manager) => {
    setSelectedManager(manager);
    setLoadingEmployees(true);
    setShowEmployeeModal(true);

    try {
      const employees = await teamManagementService.getEmployeesByManager(manager.userId);
      setManagerEmployees(employees);
    } catch (error) {
      toast.error('Failed to load team members');
      console.error(error);
    } finally {
      setLoadingEmployees(false);
    }
  };

  const handleQuickAssign = async (managerId, employeeId) => {
    try {
      await teamManagementService.quickAssignEmployee(managerId, employeeId, 'Quick assignment from overview');
      toast.success('Employee assigned successfully!');
      onRefresh();
    } catch (error) {
      toast.error(error.message);
    }
  };

  if (!teamData) return null;

  return (
    <>
      <Row>
        {/* Managers Section */}
        <Col lg={8}>
          <Card className="hover-lift" style={{ borderColor: '#ff6600' }}>
            <Card.Header className="d-flex justify-content-between align-items-center" style={{ backgroundColor: '#fff4e6' }}>
              <h5 className="mb-0 d-flex align-items-center" style={{ color: '#e65c00' }}>
                <People className="me-2" />
                Team Managers ({teamData.overview.totalManagers})
              </h5>
            </Card.Header>
            <Card.Body style={{ maxHeight: '600px', overflowY: 'auto' }}>
              {teamData.overview.managers.length === 0 ? (
                <div className="text-center py-4" style={{ color: '#ff6600' }}>
                  <PersonCircle size={48} className="mb-3" />
                  <p className="text-muted">No managers found</p>
                </div>
              ) : (
                <Row>
                  {teamData.overview.managers.map((manager) => (
                    <Col md={6} key={manager.userId} className="mb-3">
                      <Card className="h-100 hover-scale" style={{ borderTop: '4px solid #ff6600' }}>
                        <Card.Body>
                          <div className="d-flex justify-content-between align-items-start mb-2">
                            <div>
                              <h6 className="mb-1" style={{ color: '#e65c00' }}>{manager.fullName}</h6>
                              <small className="text-muted d-flex align-items-center">
                                <Envelope size={12} className="me-1" />
                                {manager.email}
                              </small>
                            </div>
                            <Badge 
                              bg={manager.totalEmployees > 0 ? "success" : "secondary"} 
                              className="hover-lift"
                              style={{ fontWeight: '600' }}
                            >
                              {manager.totalEmployees} {manager.totalEmployees === 1 ? 'member' : 'members'}
                            </Badge>
                          </div>

                          {manager.departmentName && (
                            <p className="mb-1 small" style={{ color: '#b35900' }}>
                              <strong>Dept:</strong> {manager.departmentName}
                            </p>
                          )}
                          {manager.designationTitle && (
                            <p className="mb-2 small" style={{ color: '#b35900' }}>
                              <strong>Title:</strong> {manager.designationTitle}
                            </p>
                          )}

                          <div className="d-grid gap-2">
                            <Button
                              variant="outline-warning"
                              size="sm"
                              onClick={() => handleViewEmployees(manager)}
                              disabled={manager.totalEmployees === 0}
                              style={{ borderColor: '#ff6600', color: '#ff6600' }}
                            >
                              <People size={14} className="me-1" />
                              View Team ({manager.totalEmployees})
                            </Button>
                          </div>
                        </Card.Body>
                      </Card>
                    </Col>
                  ))}
                </Row>
              )}
            </Card.Body>
          </Card>
        </Col>

        {/* Unassigned Employees */}
        <Col lg={4}>
          <Card className="hover-lift" style={{ borderColor: '#ff6600' }}>
            <Card.Header className="d-flex justify-content-between align-items-center" style={{ backgroundColor: '#fff4e6' }}>
              <h5 className="mb-0 d-flex align-items-center" style={{ color: '#e65c00' }}>
                <PersonPlus className="me-2" />
                Unassigned Employees ({teamData.overview.unassignedEmployees})
              </h5>
            </Card.Header>
            <Card.Body style={{ maxHeight: '600px', overflowY: 'auto' }}>
              {teamData.overview.unassignedEmployeesList.length === 0 ? (
                <div className="text-center py-4" style={{ color: '#228B22' }}>
                  <PersonCircle size={48} className="mb-3" />
                  <p className="text-muted">All employees are assigned!</p>
                </div>
              ) : (
                <ListGroup variant="flush">
                  {teamData.overview.unassignedEmployeesList.map((employee) => (
                    <ListGroup.Item key={employee.userId} className="px-0 hover-lift" style={{ cursor: 'default' }}>
                      <div className="d-flex justify-content-between align-items-center">
                        <div>
                          <h6 className="mb-1" style={{ color: '#e65c00' }}>{employee.fullName}</h6>
                          <small className="text-muted" style={{ color: '#804000' }}>{employee.email}</small>
                          {employee.departmentName && (
                            <div><small className="text-info" style={{ color: '#b35900' }}>{employee.departmentName}</small></div>
                          )}
                        </div>
                        {teamData.overview.managers.length > 0 && (
                          <div className="btn-group dropup">
                            <Button
                              variant="outline-warning"
                              size="sm"
                              className="dropdown-toggle"
                              data-bs-toggle="dropdown"
                              style={{ borderColor: '#ff6600', color: '#ff6600' }}
                            >
                              Assign
                            </Button>
                            <ul className="dropdown-menu" style={{ minWidth: 'auto' }}>
                              {teamData.overview.managers.map((manager) => (
                                <li key={manager.userId}>
                                  <button
                                    className="dropdown-item"
                                    onClick={() => handleQuickAssign(manager.userId, employee.userId)}
                                    style={{ cursor: 'pointer' }}
                                  >
                                    {manager.fullName}
                                  </button>
                                </li>
                              ))}
                            </ul>
                          </div>
                        )}
                      </div>
                    </ListGroup.Item>
                  ))}
                </ListGroup>
              )}
            </Card.Body>
          </Card>
        </Col>
      </Row>

      {/* Team Members Modal */}
      <Modal show={showEmployeeModal} onHide={() => setShowEmployeeModal(false)} size="lg" centered>
        <Modal.Header closeButton style={{ backgroundColor: '#ff6600', color: '#fff' }}>
          <Modal.Title>
            <People className="me-2" />
            {selectedManager?.fullName}'s Team
          </Modal.Title>
        </Modal.Header>
        <Modal.Body>
          {loadingEmployees ? (
            <div className="text-center py-4" style={{ color: '#ff6600' }}>
              <Spinner animation="border" />
              <p className="mt-2">Loading team members...</p>
            </div>
          ) : (
            <>
              {managerEmployees.length === 0 ? (
                <div className="text-center py-4" style={{ color: '#b35900' }}>
                  <PersonCircle size={48} className="mb-3" />
                  <p className="text-muted">No team members found</p>
                </div>
              ) : (
                <Row>
                  {managerEmployees.map((employee) => (
                    <Col md={6} key={employee.userId} className="mb-3">
                      <Card className="hover-lift" style={{ borderTop: '4px solid #ff6600' }}>
                        <Card.Body>
                          <h6 className="mb-1" style={{color:'#e65c00'}}>{employee.fullName}</h6>
                          <p className="text-muted mb-1" style={{ color: '#804000' }}>
                            <Envelope size={12} className="me-1" />
                            {employee.email}
                          </p>
                          {employee.departmentName && (
                            <p className="mb-1 small" style={{ color: '#b35900' }}>
                              <strong>Dept:</strong> {employee.departmentName}
                            </p>
                          )}
                          {employee.designationTitle && (
                            <p className="mb-1 small" style={{ color: '#b35900' }}>
                              <strong>Title:</strong> {employee.designationTitle}
                            </p>
                          )}
                          <p className="mb-0 small text-info" style={{ color: '#ff6600' }}>
                            <Calendar3 size={12} className="me-1" />
                            Assigned: {new Date(employee.assignedDate).toLocaleDateString()}
                          </p>
                        </Card.Body>
                      </Card>
                    </Col>
                  ))}
                </Row>
              )}
            </>
          )}
        </Modal.Body>
        <Modal.Footer>
          <Button variant="outline-warning" onClick={() => setShowEmployeeModal(false)}>
            Close
          </Button>
        </Modal.Footer>
      </Modal>
    </>
  );
};

export default TeamOverview;
