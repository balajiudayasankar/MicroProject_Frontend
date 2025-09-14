import React, { useState, useEffect } from 'react';
import objectiveService from '../../services/objectiveService';
import userService from '../../services/userService';
import { Table, Button, Modal, Form, Spinner } from 'react-bootstrap';
import { PlusCircle, PencilSquare, Trash } from 'react-bootstrap-icons';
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

  const fetchData = async () => {
    setLoading(true);
    try {
      const [objData, userData] = await Promise.all([
        objectiveService.getAllObjectives(),
        userService.getAllUsers(),
      ]);
      setObjectives(objData);
      setManagers(userData.filter(user => user.role === 'Manager' && user.isActive));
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

  const openEditModal = obj => {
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
    setSaving(true);

    // Basic date validation could be added here

    try {
      if (editingId) {
        await objectiveService.updateObjective(editingId, formData);
        toast.success('Objective updated');
      } else {
        await objectiveService.createObjective(formData);
        toast.success('Objective created');
      }
      fetchData();
      setModalVisible(false);
    } catch {
      toast.error('Save failed');
    } finally {
      setSaving(false);
    }
  };

  return (
    <>
      <div className="d-flex justify-content-between align-items-center mb-3">
        <h4>Objectives</h4>
        <Button variant="primary" onClick={openAddModal}>
          <PlusCircle className="me-2" />
          Add Objective
        </Button>
      </div>

      {loading ? (
        <div className="text-center py-4"><Spinner animation="border" /></div>
      ) : (
        <Table hover responsive bordered>
          <thead className="table-light">
            <tr>
              <th>Title</th>
              <th>Description</th>
              <th>Start Date</th>
              <th>End Date</th>
              <th>Assigned Manager</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody>
            {objectives.length === 0 ? (
              <tr><td colSpan="6" className="text-center">No objectives found.</td></tr>
            ) : (
              objectives.map(obj => (
                <tr key={obj.objectiveId}>
                  <td>{obj.title}</td>
                  <td>{obj.description}</td>
                  <td>{obj.startDate.split('T')[0]}</td>
                  <td>{obj.endDate.split('T')[0]}</td>
                  <td>{obj.assignedTo || 'Unassigned'}</td>
                  <td>
                    <Button variant="outline-primary" size="sm" className="me-2" onClick={() => openEditModal(obj)}>
                      <PencilSquare />
                    </Button>
                    <Button variant="outline-danger" size="sm" onClick={() => handleDelete(obj.objectiveId)}>
                      <Trash />
                    </Button>
                  </td>
                </tr>
              ))
            )}
          </tbody>
        </Table>
      )}

      <Modal show={modalVisible} onHide={() => setModalVisible(false)} backdrop="static" keyboard={false}>
        <Modal.Header closeButton>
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
              />
            </Form.Group>

            <Form.Group controlId="description" className="mb-3">
              <Form.Label>Description</Form.Label>
              <Form.Control
                as="textarea"
                rows={3}
                value={formData.description}
                onChange={e => setFormData({ ...formData, description: e.target.value })}
              />
            </Form.Group>

            <Form.Group controlId="startDate" className="mb-3">
              <Form.Label>Start Date</Form.Label>
              <Form.Control
                type="date"
                required
                value={formData.startDate}
                onChange={e => setFormData({ ...formData, startDate: e.target.value })}
              />
            </Form.Group>

            <Form.Group controlId="endDate" className="mb-3">
              <Form.Label>End Date</Form.Label>
              <Form.Control
                type="date"
                required
                value={formData.endDate}
                onChange={e => setFormData({ ...formData, endDate: e.target.value })}
              />
            </Form.Group>

            {!editingId && (
              <Form.Group controlId="assignedToId" className="mb-3">
                <Form.Label>Assign to Manager</Form.Label>
                <Form.Select
                  value={formData.assignedToId}
                  onChange={e => setFormData({ ...formData, assignedToId: e.target.value })}
                  required
                >
                  <option value="">Select a manager</option>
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
            <Button variant="secondary" onClick={() => setModalVisible(false)}>Cancel</Button>
            <Button variant="primary" type="submit" disabled={saving}>{saving ? 'Saving...' : 'Save'}</Button>
          </Modal.Footer>
        </Form>
      </Modal>
    </>
  );
};

export default ObjectiveManagement;
