import React, { useEffect, useState } from 'react';
import userService from '../../services/userService';
import adminService from '../../services/adminService';
import {
  Button,
  Modal,
  Form,
  Spinner,
  Row,
  Col,
  InputGroup,
  Badge,
  Card,
  Collapse,
} from 'react-bootstrap';
import { PlusCircle, Search, ChevronDown, ChevronUp } from 'react-bootstrap-icons';
import { toast } from 'react-toastify';

const initialFormData = {
  fullName: '',
  email: '',
  password: '',
  role: 'Employee',
  departmentId: '',
  designationId: '',
};

const UserManagement = () => {
  const [users, setUsers] = useState([]);
  const [departments, setDepartments] = useState([]);
  const [designations, setDesignations] = useState([]);
  const [loading, setLoading] = useState(true);
  const [showModal, setShowModal] = useState(false);
  const [formData, setFormData] = useState(initialFormData);
  const [editingUserId, setEditingUserId] = useState(null);
  const [saving, setSaving] = useState(false);
  const [searchTerm, setSearchTerm] = useState('');
  const [filterRole, setFilterRole] = useState('');
  const [filterDepartment, setFilterDepartment] = useState('');
  const [filterDesignation, setFilterDesignation] = useState('');
  const [expandedUserIds, setExpandedUserIds] = useState(new Set());

  const fetchData = async () => {
    setLoading(true);
    try {
      const [userData, deptData, desigData] = await Promise.all([
        userService.getAllUsers(),
        adminService.getDepartments(),
        adminService.getDesignations(),
      ]);
      setUsers(userData);
      setDepartments(deptData);
      setDesignations(desigData);
    } catch {
      toast.error('Failed to fetch data.');
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchData();
  }, []);

  const openAddModal = () => {
    setFormData(initialFormData);
    setEditingUserId(null);
    setShowModal(true);
  };

  /*
  // Edit functionality commented as per your instruction
  const openEditModal = (user) => {
    setFormData({
      fullName: user.fullName,
      email: user.email,
      password: '',
      role: user.role,
      departmentId: user.departmentId || '',
      designationId: user.designationId || '',
    });
    setEditingUserId(user.userId);
    setShowModal(true);
  };
  */

  const handleDelete = async (userId) => {
    if (window.confirm('Are you sure you want to delete this user?')) {
      try {
        await userService.deleteUser(userId);
        toast.success('User deleted.');
        await fetchData();
      } catch (error) {
        const message =
          error.response?.data?.message ||
          error.message ||
          'Failed to delete user.';
        toast.error(message);
      }
    }
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setSaving(true);
    try {
      const userData = {
        fullName: formData.fullName,
        email: formData.email,
        role: formData.role,
        departmentId: formData.departmentId ? parseInt(formData.departmentId) : null,
        designationId: formData.designationId ? parseInt(formData.designationId) : null,
      };

      if (editingUserId) {
        // Editing disabled by request
      } else {
        userData.password = formData.password;
        await userService.createUser(userData);
        toast.success('User created and welcome email sent.');
      }
      await fetchData();
      setShowModal(false);
    } catch (error) {
      const message =
        error.response?.data?.message || error.message || 'Failed to save user.';
      toast.error(message);
    } finally {
      setSaving(false);
    }
  };

  // Filter and search only by name
  const filteredUsers = users.filter(user => {
    if (
      filterRole && user.role.toLowerCase() !== filterRole.toLowerCase()
    ) return false;
    if (
      filterDepartment &&
      user.departmentName?.toLowerCase() !== filterDepartment.toLowerCase()
    ) return false;
    if (
      filterDesignation &&
      user.designationTitle?.toLowerCase() !== filterDesignation.toLowerCase()
    ) return false;
    if (
      searchTerm &&
      !user.fullName.toLowerCase().includes(searchTerm.toLowerCase())
    ) return false;
    return true;
  });

  const toggleExpand = (userId) => {
    setExpandedUserIds(prev => {
      const newSet = new Set(prev);
      if (newSet.has(userId)) {
        newSet.delete(userId);
      } else {
        newSet.add(userId);
      }
      return newSet;
    });
  };

  return (
    <>
      <div className="mb-3 d-flex flex-wrap justify-content-between gap-3 align-items-center">
        <h4 style={{ color: '#e65c00', fontWeight: '700' }}>User Management</h4>
        <InputGroup style={{ maxWidth: 300 }}>
          <InputGroup.Text style={{ backgroundColor: '#ff6600', borderColor: '#ff6600', color: '#fff' }}>
            <Search />
          </InputGroup.Text>
          <Form.Control
            placeholder="Search by user name"
            value={searchTerm}
            onChange={e => setSearchTerm(e.target.value)}
            style={{ borderColor: '#ff6600' }}
            aria-label="Search users by name"
          />
        </InputGroup>

        <Form.Select
          value={filterRole}
          onChange={e => setFilterRole(e.target.value)}
          style={{ maxWidth: 180, borderColor: '#ff6600', color: filterRole ? '#000' : '#6c757d' }}
          aria-label="Filter by Role"
        >
          <option value="">Filter by Role</option>
          {[...new Set(users.map(u => u.role))].filter(Boolean).map(role => (
            <option key={role} value={role}>{role}</option>
          ))}
        </Form.Select>

        <Form.Select
          value={filterDepartment}
          onChange={e => setFilterDepartment(e.target.value)}
          style={{ maxWidth: 180, borderColor: '#ff6600', color: filterDepartment ? '#000' : '#6c757d' }}
          aria-label="Filter by Department"
        >
          <option value="">Filter by Department</option>
          {[...new Set(users.map(u => u.departmentName))].filter(Boolean).map(dept => (
            <option key={dept} value={dept}>{dept}</option>
          ))}
        </Form.Select>

        <Form.Select
          value={filterDesignation}
          onChange={e => setFilterDesignation(e.target.value)}
          style={{ maxWidth: 180, borderColor: '#ff6600', color: filterDesignation ? '#000' : '#6c757d' }}
          aria-label="Filter by Designation"
        >
          <option value="">Filter by Designation</option>
          {[...new Set(users.map(u => u.designationTitle))].filter(Boolean).map(desig => (
            <option key={desig} value={desig}>{desig}</option>
          ))}
        </Form.Select>

        <Button variant="warning" onClick={openAddModal} className="d-flex align-items-center gap-2">
          <PlusCircle />
          Add User
        </Button>
      </div>

      {loading ? (
        <div className="text-center py-4" style={{ color: '#ff6600' }}>
          <Spinner animation="border" />
        </div>
      ) : (
        <>
          {filteredUsers.length === 0 ? (
            <div className="text-center p-5" style={{ backgroundColor: '#fff4e6', borderRadius: '8px', color: '#ff6600' }}>
              No users found.
            </div>
          ) : (
            filteredUsers.map(user => {
              const isExpanded = expandedUserIds.has(user.userId);
              return (
                <Card key={user.userId} className="mb-3 shadow-sm" style={{ borderLeft: '5px solid #ff6600' }}>
                  <Card.Body>
                    <Row className="align-items-center">
                      <Col xs={10} sm={11}>
                        <div className="d-flex justify-content-between align-items-center">
                          <div>
                            <h5 style={{ color: '#e65c00', marginBottom: 0 }}>{user.fullName}</h5>
                            <p className="mb-0 text-muted">{user.role} • {user.email}</p>
                          </div>
                        </div>
                      </Col>
                      <Col xs={2} sm={1} className="text-end">
                        <Button 
                          variant="link" 
                          onClick={() => toggleExpand(user.userId)} 
                          aria-expanded={isExpanded} 
                          aria-controls={`user-details-${user.userId}`} 
                          className="text-decoration-none"
                          style={{ color: '#ff6600' }}
                          title={isExpanded ? 'Collapse details' : 'Expand details'}
                        >
                          {isExpanded ? <ChevronUp size={22} /> : <ChevronDown size={22} />}
                        </Button>
                      </Col>
                    </Row>

                    <Collapse in={isExpanded}>
                      <div id={`user-details-${user.userId}`} className="mt-3" style={{ color: '#333' }}>
                        <Row>
                          <Col md={4}>
                            <strong>Department:</strong> {user.departmentName || '-'}
                          </Col>
                          <Col md={4}>
                            <strong>Designation:</strong> {user.designationTitle || '-'}
                          </Col>
                          <Col md={4}>
                            <strong>Status:</strong>{' '}
                            <Badge bg={user.isActive ? 'success' : 'danger'}>
                              {user.isActive ? 'Active' : 'Inactive'}
                            </Badge>{' '}
                            {user.isTemporaryPassword && (
                              <Badge bg="warning" text="dark" className="ms-1">
                                Temp Password
                              </Badge>
                            )}
                          </Col>
                        </Row>
                        {/* Uncomment to enable edit if required later */}
                        {/* <div className="mt-3 d-flex gap-2">
                          <Button variant="outline-warning" size="sm" onClick={() => openEditModal(user)} disabled>
                            <PencilSquare /> Edit
                          </Button>
                        </div> */}
                      </div>
                    </Collapse>
                  </Card.Body>
                </Card>
              );
            })
          )}
        </>
      )}

      <Modal show={showModal} onHide={() => setShowModal(false)} backdrop="static" size="lg" centered>
        <Modal.Header closeButton style={{ backgroundColor: '#ff6600', color: '#fff' }}>
          <Modal.Title>{editingUserId ? 'Edit User' : 'Add New User'}</Modal.Title>
        </Modal.Header>
        <Form onSubmit={handleSubmit}>
          <Modal.Body>
            <Row>
              <Col md={6}>
                <Form.Group className="mb-3">
                  <Form.Label>Full Name *</Form.Label>
                  <Form.Control
                    type="text"
                    value={formData.fullName}
                    onChange={e => setFormData({ ...formData, fullName: e.target.value })}
                    required
                    minLength={3}
                    maxLength={100}
                    placeholder="Enter full name (3-100 characters)"
                  />
                </Form.Group>
              </Col>
              <Col md={6}>
                <Form.Group className="mb-3">
                  <Form.Label>Email *</Form.Label>
                  <Form.Control
                    type="email"
                    value={formData.email}
                    onChange={e => setFormData({ ...formData, email: e.target.value })}
                    required
                    disabled={!!editingUserId}
                    pattern="^[a-zA-Z0-9._%+-]+@gmail\.com$"
                    title="Email must be a valid Gmail address (example@gmail.com)"
                    placeholder="example@gmail.com"
                  />
                </Form.Group>
              </Col>
            </Row>

            {!editingUserId && (
              <Form.Group className="mb-3">
                <Form.Label>Temporary Password *</Form.Label>
                <Form.Control
                  type="password"
                  value={formData.password}
                  onChange={e => setFormData({ ...formData, password: e.target.value })}
                  required
                  title="Password must be numeric and at least 6 digits"
                  placeholder="At least 6 digits, numbers only"
                />
                <Form.Text className="text-muted">
                  User will receive this password via email and must change it on first login.
                </Form.Text>
              </Form.Group>
            )}

            <Row>
              <Col md={4}>
                <Form.Group className="mb-3">
                  <Form.Label>Role *</Form.Label>
                  <Form.Select
                    value={formData.role}
                    onChange={e => setFormData({ ...formData, role: e.target.value })}
                    required
                  >
                    <option value="" disabled>Select Role</option>
                    <option value="Employee">Employee</option>
                    <option value="Manager">Manager</option>
                    <option value="Admin">Admin</option>
                  </Form.Select>
                </Form.Group>
              </Col>
              <Col md={4}>
                <Form.Group className="mb-3">
                  <Form.Label>Department</Form.Label>
                  <Form.Select
                    value={formData.departmentId}
                    onChange={e => setFormData({ ...formData, departmentId: e.target.value })}
                  >
                    <option value="" disabled>Select Department</option>
                    {departments.map(dept => (
                      <option key={dept.departmentId} value={dept.departmentId}>
                        {dept.name}
                      </option>
                    ))}
                  </Form.Select>
                </Form.Group>
              </Col>
              <Col md={4}>
                <Form.Group className="mb-3">
                  <Form.Label>Designation</Form.Label>
                  <Form.Select
                    value={formData.designationId}
                    onChange={e => setFormData({ ...formData, designationId: e.target.value })}
                  >
                    <option value="" disabled>Select Designation</option>
                    {designations.map(desig => (
                      <option key={desig.designationId} value={desig.designationId}>
                        {desig.title}
                      </option>
                    ))}
                  </Form.Select>
                </Form.Group>
              </Col>
            </Row>
          </Modal.Body>
          <Modal.Footer>
            <Button variant="outline-secondary" onClick={() => setShowModal(false)}>Cancel</Button>
            <Button variant="warning" type="submit" disabled={saving} style={{ color: '#fff' }}>
              {saving ? 'Saving...' : 'Save'}
            </Button>
          </Modal.Footer>
        </Form>
      </Modal>
    </>
  );
};

export default UserManagement;
