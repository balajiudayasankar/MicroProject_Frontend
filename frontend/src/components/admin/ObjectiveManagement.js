import React, { useState, useEffect } from 'react';
import objectiveService from '../../services/objectiveService';
import userService from '../../services/userService';
import { Card, Button, Modal, Form, Spinner, Row, Col, InputGroup } from 'react-bootstrap';
import { PlusCircle, PencilSquare, Trash, Search } from 'react-bootstrap-icons';
import { toast } from 'react-toastify';

const initialFormData = {
  title: '',
  description: '',
  startDate: '',
  endDate: '',
  assignedToId: '',
};

const ObjectiveManagement = () => {
  const [objectives, setObjectives] = useState([]);
  const [managers, setManagers] = useState([]);
  const [loading, setLoading] = useState(true);
  const [modalVisible, setModalVisible] = useState(false);
  const [formData, setFormData] = useState(initialFormData);
  const [editingId, setEditingId] = useState(null);
  const [saving, setSaving] = useState(false);
  const [searchTerm, setSearchTerm] = useState('');

  const fetchData = async () => {
    setLoading(true);
    try {
      const [objData, userData] = await Promise.all([
        objectiveService.getAllObjectives(),
        userService.getAllUsers(),
      ]);
      setManagers(userData.filter(user => user.role === 'Manager' && user.isActive));
      // Sort objectives by startDate ascending
      const sortedObjectives = objData.slice().sort((a, b) =>
        new Date(a.startDate) - new Date(b.startDate)
      );
      setObjectives(sortedObjectives);
    } catch {
      toast.error('Failed to fetch data');
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchData();
  }, []);

  const openAddModal = () => {
    setFormData(initialFormData);
    setEditingId(null);
    setModalVisible(true);
  };

  const openEditModal = (obj) => {
    setFormData({
      title: obj.title,
      description: obj.description,
      startDate: obj.startDate.split('T')[0],
      endDate: obj.endDate.split('T')[0],
      assignedToId: obj.assignedToId || '',
    });
    setEditingId(obj.objectiveId);
    setModalVisible(true);
  };

  const handleDelete = async (id) => {
    if (window.confirm('Are you sure you want to delete this objective?')) {
      try {
        await objectiveService.deleteObjective(id);
        toast.success('Objective deleted');
        fetchData();
      } catch {
        toast.error('Delete failed');
      }
    }
  };

  const handleSubmit = async (e) => {
    e.preventDefault();

    if (!formData.title.trim()) {
      return toast.error('Title is required');
    }
    if (!formData.description.trim()) {
      return toast.error('Description is required');
    }
    if (!formData.startDate) {
      return toast.error('Start date is required');
    }
    if (!formData.endDate) {
      return toast.error('End date is required');
    }
    if (new Date(formData.startDate) > new Date(formData.endDate)) {
      return toast.error('Start date must be before end date');
    }
    if (!formData.assignedToId && !editingId) {
      return toast.error('Please assign the objective to a manager');
    }

    setSaving(true);
    try {
      if (editingId) {
        await objectiveService.updateObjective(editingId, formData);
        toast.success('Objective updated successfully');
      } else {
        await objectiveService.createObjective(formData);
        toast.success('Objective created successfully');
      }
      fetchData();
      setModalVisible(false);
    } catch (error) {
      if (error.response && error.response.data) {
        let message = '';
        if (error.response.data.message) {
          message = error.response.data.message;
        } else if (Array.isArray(error.response.data)) {
          message = error.response.data.join(', ');
        } else if (typeof error.response.data === 'string') {
          message = error.response.data;
        } else {
          message = 'Save failed due to unknown error';
        }
        toast.error(message);
      } else if (error.message) {
        toast.error(error.message);
      } else {
        toast.error('Save failed');
      }
    } finally {
      setSaving(false);
    }
  };

  // Filter objectives based on search term (case-insensitive)
  const filteredObjectives = objectives.filter(obj =>
    obj.title.toLowerCase().includes(searchTerm.trim().toLowerCase())
  );

  return (
    <>
      <div className="d-flex justify-content-between align-items-center mb-3 flex-wrap gap-2">
        <h4 style={{ color: '#e65c00', fontWeight: '700' }}>Objectives</h4>
        <InputGroup style={{ maxWidth: 300 }}>
          <InputGroup.Text id="search-icon" style={{ backgroundColor: '#ff6600', borderColor: '#ff6600', color: 'white' }}>
            <Search />
          </InputGroup.Text>
          <Form.Control
            type="search"
            placeholder="Search by title"
            aria-label="Search objectives by title"
            aria-describedby="search-icon"
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
            style={{ borderColor: '#ff6600' }}
          />
        </InputGroup>
        <Button variant="warning" onClick={openAddModal} className="d-flex align-items-center gap-2">
          <PlusCircle />
          Add Objective
        </Button>
      </div>

      {loading ? (
        <div className="text-center py-4" style={{ color: '#ff6600' }}>
          <Spinner animation="border" />
        </div>
      ) : (
        <>
          {filteredObjectives.length === 0 ? (
            <div className="text-center p-5" style={{ color: '#ff6600', backgroundColor: '#fff4e6', borderRadius: '8px' }}>
              No objectives found.
            </div>
          ) : (
            <Row xs={1} md={2} lg={3} className="g-4">
              {filteredObjectives.map(obj => (
                <Col key={obj.objectiveId}>
                  <Card style={{ borderTop: '5px solid #ff6600', boxShadow: '0 3px 9px rgba(255, 102, 0, 0.3)' }}>
                    <Card.Body>
                      <Card.Title style={{ color: '#e65c00', fontWeight: '700' }}>{obj.title}</Card.Title>
                      <Card.Text style={{ height: '3.5rem', overflow: 'hidden', textOverflow: 'ellipsis' }}>
                        {obj.description}
                      </Card.Text>
                      <div className="mb-2"><strong>Start:</strong> {obj.startDate.split('T')[0]}</div>
                      <div className="mb-2"><strong>End:</strong> {obj.endDate.split('T')[0]}</div>
                      <div className="mb-3"><strong>Manager:</strong> {obj.assignedTo || 'Unassigned'}</div>
                      <div className="d-flex justify-content-end gap-2">
                        <Button 
                          variant="outline-warning" 
                          size="sm" 
                          onClick={() => openEditModal(obj)}
                          aria-label={`Edit ${obj.title}`}
                        >
                          <PencilSquare />
                        </Button>
                        <Button 
                          variant="outline-danger" 
                          size="sm" 
                          onClick={() => handleDelete(obj.objectiveId)}
                          aria-label={`Delete ${obj.title}`}
                        >
                          <Trash />
                        </Button>
                      </div>
                    </Card.Body>
                  </Card>
                </Col>
              ))}
            </Row>
          )}
        </>
      )}

      <Modal show={modalVisible} onHide={() => setModalVisible(false)} backdrop="static" keyboard={false} centered>
        <Modal.Header closeButton style={{ backgroundColor: '#ff6600', color: '#fff' }}>
          <Modal.Title>{editingId ? 'Edit Objective' : 'Add Objective'}</Modal.Title>
        </Modal.Header>
        <Form onSubmit={handleSubmit}>
          <Modal.Body>
            <Form.Group controlId="title" className="mb-3">
              <Form.Label>Title</Form.Label>
              <Form.Control
                type="text"
                required
                value={formData.title}
                onChange={e => setFormData({ ...formData, title: e.target.value })}
                placeholder="Enter objective title"
              />
            </Form.Group>

            <Form.Group controlId="description" className="mb-3">
              <Form.Label>Description</Form.Label>
              <Form.Control
                as="textarea"
                rows={3}
                value={formData.description}
                onChange={e => setFormData({ ...formData, description: e.target.value })}
                placeholder="Enter objective description"
              />
            </Form.Group>

            <Row>
              <Col md={6}>
                <Form.Group controlId="startDate" className="mb-3">
                  <Form.Label>Start Date</Form.Label>
                  <Form.Control
                    type="date"
                    required
                    value={formData.startDate}
                    onChange={e => setFormData({ ...formData, startDate: e.target.value })}
                    min={new Date().toISOString().split('T')[0]}
                  />
                </Form.Group>
              </Col>
              <Col md={6}>
                <Form.Group controlId="endDate" className="mb-3">
                  <Form.Label>End Date</Form.Label>
                  <Form.Control
                    type="date"
                    required
                    value={formData.endDate}
                    onChange={e => setFormData({ ...formData, endDate: e.target.value })}
                    min={formData.startDate || new Date().toISOString().split('T')[0]}
                  />
                </Form.Group>
              </Col>
            </Row>

            {!editingId && (
              <Form.Group controlId="assignedToId" className="mb-3">
                <Form.Label>Assign to Manager</Form.Label>
                <Form.Select
                  value={formData.assignedToId}
                  onChange={e => setFormData({ ...formData, assignedToId: e.target.value })}
                  required
                >
                  <option value="" disabled>Select a manager</option>
                  {managers.map(manager => (
                    <option key={manager.userId} value={manager.userId}>
                      {manager.fullName} ({manager.email})
                    </option>
                  ))}
                </Form.Select>
              </Form.Group>
            )}
          </Modal.Body>
          <Modal.Footer>
            <Button variant="outline-secondary" onClick={() => setModalVisible(false)}>
              Cancel
            </Button>
            <Button 
              variant="warning" 
              type="submit" 
              disabled={saving} 
              style={{ color: '#fff' }}
            >
              {saving ? 'Saving...' : 'Save'}
            </Button>
          </Modal.Footer>
        </Form>
      </Modal>
    </>
  );
};

export default ObjectiveManagement;
