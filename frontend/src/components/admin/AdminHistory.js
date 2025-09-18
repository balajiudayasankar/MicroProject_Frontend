import React, { useEffect, useState } from 'react';
import adminService from '../../services/adminService';
import { Table, Spinner, Alert, Card, Badge, Form, InputGroup } from 'react-bootstrap';
import { CalendarCheck, Trophy, Search } from 'react-bootstrap-icons';
import { formatDateTime } from '../../utils/formatters';
import { toast } from 'react-toastify';

const AdminHistory = () => {
  const [historyItems, setHistoryItems] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [searchTerm, setSearchTerm] = useState('');

  const fetchHistory = async () => {
    setLoading(true);
    setError(null);
    try {
      const data = await adminService.getAdminHistory();
      setHistoryItems(data);
    } catch (error) {
      console.error('Failed to fetch history:', error);
      setError('Failed to fetch history. Please try again.');
      toast.error('Failed to fetch history');
      setHistoryItems([]);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchHistory();
  }, []);

  // Filter items by Title or CompletedBy (case-insensitive)
  const filteredHistory = historyItems.filter(item =>
    (item.title && item.title.toLowerCase().includes(searchTerm.toLowerCase())) ||
    (item.completedBy && item.completedBy.toLowerCase().includes(searchTerm.toLowerCase()))
  );

  // Separate data into two groups
  const objectives = filteredHistory.filter(item => item.type === 'Objective');
  const keyResults = filteredHistory.filter(item => item.type === 'KeyResult');

  const getStatusBadge = (status) => (
    <Badge bg="success" style={{ backgroundColor: '#ff6600', color: '#fff', fontWeight: '600' }}>
      {status}
    </Badge>
  );

  return (
    <Card>
      <Card.Header className="d-flex align-items-center" style={{ borderBottom: '3px solid #ff6600' }}>
        <Trophy className="me-2 text-warning" style={{ color: '#ff6600' }} />
        <h4 className="mb-0" style={{ color: '#e65c00' }}>Completed Tasks History</h4>
        <Form className="ms-auto" style={{ maxWidth: 300 }}>
          <InputGroup>
            <InputGroup.Text style={{ backgroundColor: '#ff6600', borderColor: '#ff6600', color: '#fff' }}>
              <Search />
            </InputGroup.Text>
            <Form.Control
              type="search"
              placeholder="Search by Title or Completed By"
              aria-label="Search history by Title or Completed By"
              value={searchTerm}
              onChange={e => setSearchTerm(e.target.value)}
              style={{ borderColor: '#ff6600' }}
            />
          </InputGroup>
        </Form>
      </Card.Header>
      <Card.Body>
        {loading ? (
          <div className="text-center py-5" style={{ color: '#ff6600' }}>
            <Spinner animation="border" />
            <p className="mt-2">Loading history...</p>
          </div>
        ) : error ? (
          <Alert variant="danger" className="text-center">
            <h5>Error Loading History</h5>
            <p>{error}</p>
            <button className="btn btn-outline-danger" onClick={fetchHistory} style={{ borderColor: '#ff6600', color: '#ff6600' }}>
              Try Again
            </button>
          </Alert>
        ) : (
          <>
            {/* Objectives Table */}
            <h5 style={{ color: '#e07a1f', marginTop: 0, marginBottom: '1rem' }}>
              Objectives ({objectives.length})
            </h5>
            {objectives.length === 0 ? (
              <Alert variant="info" style={{ backgroundColor: '#fff4e6', color: '#ff6600' }} className="text-center py-4">
                <CalendarCheck size={48} className="mb-3 d-block mx-auto" />
                <h5>No Completed Objectives Yet</h5>
                <p>No completed objectives to display.</p>
              </Alert>
            ) : (
              <Table responsive bordered hover>
                <thead className="table-light" style={{ color: '#e65c00' }}>
                  <tr>
                    <th>Type</th>
                    <th>Title</th>
                    <th>Status</th>
                    <th>Completed Date</th>
                    <th>Completed By</th>
                    <th>Completion %</th>
                  </tr>
                </thead>
                <tbody>
                  {objectives.map((item, idx) => (
                    <tr key={`${item.type}-${item.id}-${idx}`}>
                      <td>
                        <Badge style={{ backgroundColor: '#ff6600', color: '#fff', fontWeight: '600' }}>
                          {item.type}
                        </Badge>
                      </td>
                      <td style={{ color: '#7a3e00', fontWeight: '600' }}>{item.title}</td>
                      <td>{getStatusBadge(item.status)}</td>
                      <td>{formatDateTime(item.completedDate)}</td>
                      <td>{item.completedBy}</td>
                      <td>
                        <div className="d-flex align-items-center">
                          <span className="me-2">{item.completionPercentage.toFixed(1)}%</span>
                          <div className="progress flex-grow-1" style={{ height: '6px' }}>
                            <div
                              className="progress-bar"
                              style={{
                                width: `${item.completionPercentage}%`,
                                backgroundColor: '#ff6600',
                              }}
                            ></div>
                          </div>
                        </div>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </Table>
            )}

            {/* Key Results Table */}
            <h5 style={{ color: '#e07a1f', marginTop: '2rem', marginBottom: '1rem' }}>
              Key Results ({keyResults.length})
            </h5>
            {keyResults.length === 0 ? (
              <Alert variant="info" style={{ backgroundColor: '#fff4e6', color: '#ff6600' }} className="text-center py-4">
                <CalendarCheck size={48} className="mb-3 d-block mx-auto" />
                <h5>No Completed Key Results Yet</h5>
                <p>No completed key results to display.</p>
              </Alert>
            ) : (
              <Table responsive bordered hover>
                <thead className="table-light" style={{ color: '#e65c00' }}>
                  <tr>
                    <th>Type</th>
                    <th>Title</th>
                    <th>Status</th>
                    <th>Completed Date</th>
                    <th>Completed By</th>
                    <th>Completion %</th>
                  </tr>
                </thead>
                <tbody>
                  {keyResults.map((item, idx) => (
                    <tr key={`${item.type}-${item.id}-${idx}`}>
                      <td>
                        <Badge style={{ backgroundColor: '#ff6600', color: '#fff', fontWeight: '600' }}>
                          {item.type}
                        </Badge>
                      </td>
                      <td style={{ color: '#7a3e00', fontWeight: '600' }}>{item.title}</td>
                      <td>{getStatusBadge(item.status)}</td>
                      <td>{formatDateTime(item.completedDate)}</td>
                      <td>{item.completedBy}</td>
                      <td>
                        <div className="d-flex align-items-center">
                          <span className="me-2">{item.completionPercentage.toFixed(1)}%</span>
                          <div className="progress flex-grow-1" style={{ height: '6px' }}>
                            <div
                              className="progress-bar"
                              style={{
                                width: `${item.completionPercentage}%`,
                                backgroundColor: '#ff6600',
                              }}
                            ></div>
                          </div>
                        </div>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </Table>
            )}
          </>
        )}
      </Card.Body>
    </Card>
  );
};

export default AdminHistory;
