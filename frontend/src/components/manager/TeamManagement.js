import React, { useState, useEffect } from 'react';
import managerService from '../../services/managerService';
import { Table, Button, Modal, Card, Badge, Spinner } from 'react-bootstrap';
import { PersonPlus, PersonDash, People } from 'react-bootstrap-icons';
import { toast } from 'react-toastify';

const TeamManagement = () => {
  const [allEmployees, setAllEmployees] = useState([]);
  const [myTeam, setMyTeam] = useState([]);
  const [loading, setLoading] = useState(true);
  const [modalVisible, setModalVisible] = useState(false);
  const [processing, setProcessing] = useState(false);

  const fetchData = async () => {
    setLoading(true);
    try {
      const [employeesData, teamData] = await Promise.all([
        managerService.getAllAvailableEmployees(),
        managerService.getMyTeam(),
      ]);
      setAllEmployees(employeesData);
      setMyTeam(teamData);
    } catch (error) {
      toast.error('Failed to fetch team data');
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchData();
  }, []);

  const handleAddToTeam = async (employeeId) => {
    setProcessing(true);
    try {
      await managerService.addEmployeeToTeam(employeeId);
      toast.success('Employee added to your team');
      fetchData();
    } catch (error) {
      toast.error('Failed to add employee to team');
    } finally {
      setProcessing(false);
    }
  };

  const handleRemoveFromTeam = async (employeeId) => {
    if (window.confirm('Are you sure you want to remove this employee from your team?')) {
      setProcessing(true);
      try {
        await managerService.removeEmployeeFromTeam(employeeId);
        toast.success('Employee removed from your team');
        fetchData();
      } catch (error) {
        toast.error('Failed to remove employee from team');
      } finally {
        setProcessing(false);
      }
    }
  };

  const availableEmployees = allEmployees.filter(
    emp => !myTeam.some(teamMember => teamMember.userId === emp.userId)
  );

  if (loading) {
    return (
      <div className="text-center py-5">
        <Spinner animation="border" />
        <p className="mt-2">Loading team data...</p>
      </div>
    );
  }

  return (
    <>
      <div className="row">
        <div className="col-md-6">
          <Card>
            <Card.Header className="d-flex justify-content-between align-items-center">
              <div className="d-flex align-items-center">
                <People className="me-2 text-primary" />
                <h5 className="mb-0">My Team ({myTeam.length})</h5>
              </div>
            </Card.Header>
            <Card.Body>
              {myTeam.length === 0 ? (
                <p className="text-muted text-center py-3">No team members assigned yet.</p>
              ) : (
                <Table responsive hover>
                  <thead>
                    <tr>
                      <th>Name</th>
                      <th>Email</th>
                      <th>Action</th>
                    </tr>
                  </thead>
                  <tbody>
                    {myTeam.map(member => (
                      <tr key={member.userId}>
                        <td>{member.fullName}</td>
                        <td>{member.email}</td>
                        <td>
                          <Button
                            variant="outline-danger"
                            size="sm"
                            onClick={() => handleRemoveFromTeam(member.userId)}
                            disabled={processing}
                          >
                            <PersonDash size={16} />
                          </Button>
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </Table>
              )}
            </Card.Body>
          </Card>
        </div>

        <div className="col-md-6">
          <Card>
            <Card.Header className="d-flex justify-content-between align-items-center">
              <h5 className="mb-0">Available Employees ({availableEmployees.length})</h5>
            </Card.Header>
            <Card.Body>
              {availableEmployees.length === 0 ? (
                <p className="text-muted text-center py-3">All active employees are already assigned to teams.</p>
              ) : (
                <Table responsive hover>
                  <thead>
                    <tr>
                      <th>Name</th>
                      <th>Email</th>
                      <th>Action</th>
                    </tr>
                  </thead>
                  <tbody>
                    {availableEmployees.map(employee => (
                      <tr key={employee.userId}>
                        <td>{employee.fullName}</td>
                        <td>{employee.email}</td>
                        <td>
                          <Button
                            variant="outline-success"
                            size="sm"
                            onClick={() => handleAddToTeam(employee.userId)}
                            disabled={processing}
                          >
                            <PersonPlus size={16} />
                          </Button>
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </Table>
              )}
            </Card.Body>
          </Card>
        </div>
      </div>
    </>
  );
};

export default TeamManagement;
