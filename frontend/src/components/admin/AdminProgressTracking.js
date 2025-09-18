import React, { useState, useEffect } from 'react';
import adminService from '../../services/adminService';
import {
  Card, Row, Col, ProgressBar,
  Spinner, Alert, Form, InputGroup, Button
} from 'react-bootstrap';
import { Bullseye, Search } from 'react-bootstrap-icons';
import { toast } from 'react-toastify';
import { formatDateTime } from '../../utils/formatters';
import { Bar, Doughnut } from 'react-chartjs-2';
import {
  Chart as ChartJS,
  CategoryScale,
  LinearScale,
  BarElement,
  ArcElement,
  Title,
  Tooltip,
  Legend,
} from 'chart.js';

ChartJS.register(
  CategoryScale,
  LinearScale,
  BarElement,
  ArcElement,
  Title,
  Tooltip,
  Legend
);

const getProgressVariant = (percent) => {
  if (percent < 25) return 'danger';
  if (percent < 50) return 'warning';
  if (percent < 70) return 'orange';
  return 'success';
};

const AdminProgressTracking = () => {
  const [pendingObjectives, setPendingObjectives] = useState([]);
  const [filteredObjectives, setFilteredObjectives] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [searchTitle, setSearchTitle] = useState('');
  const [selectedManager, setSelectedManager] = useState('');
  const [showVisualization, setShowVisualization] = useState(false);

  // Pagination
  const [currentPage, setCurrentPage] = useState(1);
  const ITEMS_PER_PAGE = 5;

  const fetchPendingObjectives = async () => {
    setLoading(true);
    setError(null);
    try {
      const data = await adminService.getPendingObjectives();
      setPendingObjectives(data);
      setFilteredObjectives(data);
    } catch (error) {
      toast.error('Failed to fetch objectives');
      setError('Failed to fetch objectives. Please try again.');
      setPendingObjectives([]);
      setFilteredObjectives([]);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchPendingObjectives();
    const interval = setInterval(fetchPendingObjectives, 30000);
    return () => clearInterval(interval);
  }, []);

  useEffect(() => {
    let filtered = pendingObjectives;
    if (searchTitle.trim() !== '') {
      filtered = filtered.filter(o =>
        o.objectiveTitle.toLowerCase().includes(searchTitle.toLowerCase())
      );
    }
    if (selectedManager !== '') {
      filtered = filtered.filter(o => o.managerName === selectedManager);
    }
    setFilteredObjectives(filtered);
    setCurrentPage(1);
  }, [searchTitle, selectedManager, pendingObjectives]);

  const managers = [...new Set(pendingObjectives.map(o => o.managerName))].sort();
  const paginatedObjectives = filteredObjectives.slice(
    (currentPage - 1) * ITEMS_PER_PAGE,
    currentPage * ITEMS_PER_PAGE
  );
  const totalPages = Math.ceil(filteredObjectives.length / ITEMS_PER_PAGE);

  // Clean Bar chart for completion %
  const barData = {
    labels: filteredObjectives.map(o => o.objectiveTitle),
    datasets: [{
      label: 'Completion (%)',
      data: filteredObjectives.map(o => o.completionPercentage),
      backgroundColor: '#ff6600',
      borderRadius: 3,
      borderSkipped: false,
    }]
  };
  const barOptions = {
    responsive: true,
    plugins: {
      legend: { display: false },
      title: {
        display: true,
        text: 'Objective Completion %',
        color: '#ff6600',
        font: { size: 20, weight: 'bold' }
      }
    },
    scales: {
      x: {
        ticks: { color: '#ff6600', font: { weight: 'bold' }},
        grid: { color: '#ffe6cc' }
      },
      y: {
        beginAtZero: true,
        max: 100,
        ticks: { stepSize: 10, color: '#ff6600', font: { weight: 'bold' }},
        grid: { color: '#ffe6cc' },
        title: {
          display: true,
          text: 'Completion (%)',
          color: '#ff6600',
          font: { weight: 'bold' }
        }
      }
    }
  };

  // Doughnut chart: count of objectives by progress color range
  const completed = filteredObjectives.filter(obj => obj.completionPercentage >= 70).length;
  const orange = filteredObjectives.filter(obj => obj.completionPercentage >= 50 && obj.completionPercentage < 70).length;
  const yellow = filteredObjectives.filter(obj => obj.completionPercentage >= 25 && obj.completionPercentage < 50).length;
  const red = filteredObjectives.filter(obj => obj.completionPercentage < 25).length;

  const donutData = {
    labels: ['Completed (70-100%)', 'Orange (50-69%)', 'Yellow (25-49%)', 'Red (<25%)'],
    datasets: [{
      data: [completed, orange, yellow, red],
      backgroundColor: ['#2ecc40', '#ff6600', '#ffc300', '#ff4136'],
      borderColor: ['white', 'white', 'white', 'white'],
      borderWidth: 2
    }]
  };
  const donutOptions = {
    plugins: {
      legend: { position: 'bottom', labels: { color: '#ff6600', font: { weight: 'bold' } } },
      title: {
        display: true,
        text: 'Objective Distribution by Progress',
        color: '#ff6600',
        font: { size: 18, weight: 'bold' }
      }
    }
  };

  if (loading) {
    return (
      <div className="text-center py-5" style={{ color: '#ff6600' }}>
        <Spinner animation="border" />
        <div>Loading objectives...</div>
      </div>
    );
  }

  if (error) {
    return (
      <Alert variant="danger" className="text-center">
        <h5>Error Loading Objectives</h5>
        <p>{error}</p>
      </Alert>
    );
  }

  return (
    <>
      <div className="mb-3 d-flex flex-wrap gap-3 align-items-center justify-content-between">
        <h4 style={{ color: '#e07a1f', fontWeight: 'bold' }}>Manager Progress Tracking</h4>
        <div className="d-flex gap-2 flex-wrap align-items-center">
          <InputGroup>
            <InputGroup.Text style={{ backgroundColor: '#ff6600', color: 'white' }}>
              <Search />
            </InputGroup.Text>
            <Form.Control
              type="search"
              placeholder="Search objectives..."
              value={searchTitle}
              onChange={e => setSearchTitle(e.target.value)}
              style={{ borderColor: '#ff6600', minWidth: 250 }}
            />
          </InputGroup>
          <Form.Select
            aria-label="Filter by Manager"
            value={selectedManager}
            onChange={e => setSelectedManager(e.target.value)}
            style={{ borderColor: '#ff6600', minWidth: 200 }}
          >
            <option value="">Filter by Manager</option>
            {managers.map(mgr => (
              <option key={mgr} value={mgr}>{mgr}</option>
            ))}
          </Form.Select>
          <Button
            variant={showVisualization ? 'outline-warning' : 'warning'}
            onClick={() => setShowVisualization(!showVisualization)}
          >
            {showVisualization ? 'Show List' : 'Show Visualization'}
          </Button>
        </div>
      </div>

      {showVisualization ? (
        <Row>
          <Col md={8}>
            <Card className="mb-4 shadow-sm">
              <Card.Body style={{ height: 320 }}>
                <Bar data={barData} options={barOptions} />
              </Card.Body>
            </Card>
          </Col>
          <Col md={4}>
            <Card className="mb-4 shadow-sm">
              <Card.Body style={{ height: 320 }}>
                <Doughnut data={donutData} options={donutOptions} />
              </Card.Body>
            </Card>
          </Col>
        </Row>
      ) : (
        <>
          {filteredObjectives.length === 0 ? (
            <Alert variant="info" className="text-center" style={{ color: '#ff6600', backgroundColor: '#fff2e6' }}>
              <Bullseye size={48} className="mb-3 mx-auto d-block" />
              <h5>No objectives match search or filter criteria</h5>
            </Alert>
          ) : (
            <>
              <Row>
                {paginatedObjectives.map(obj => (
                  <Col lg={6} key={obj.adminProgressId} className="mb-4">
                    <Card className="h-100 shadow-sm" style={{ borderTop: '4px solid #ff6600' }}>
                      <Card.Header style={{ color: '#e07a1f', fontWeight: '600', backgroundColor: '#fff9f0' }}>
                        {obj.objectiveTitle}
                        <div className="small text-muted">Manager: {obj.managerName}</div>
                      </Card.Header>
                      <Card.Body>
                        <p>{obj.description}</p>
                        <div><strong>Status: </strong>{obj.status || 'Unknown'}</div>
                        <div><strong>Submitted: </strong>{formatDateTime(obj.createdAt)}</div>
                        <div className="mt-3">
                          <strong>Completion Progress:</strong>
                          <ProgressBar
                            now={obj.completionPercentage}
                            label={`${Math.round(obj.completionPercentage)}%`}
                            variant={getProgressVariant(obj.completionPercentage) === 'orange' ? undefined : getProgressVariant(obj.completionPercentage)}
                            style={getProgressVariant(obj.completionPercentage) === 'orange' ? { backgroundColor: '#ff6600', height: 24 } : { height: 24 }}
                          />
                        </div>
                      </Card.Body>
                    </Card>
                  </Col>
                ))}
              </Row>
              <div className="d-flex justify-content-center">
                <Button
                  variant="outline-warning"
                  disabled={currentPage === 1}
                  onClick={() => setCurrentPage(p => p - 1)}
                  className="me-2"
                >
                  Previous
                </Button>
                <Button
                  variant="outline-warning"
                  disabled={currentPage === totalPages}
                  onClick={() => setCurrentPage(p => p + 1)}
                >
                  Next
                </Button>
              </div>
            </>
          )}
        </>
      )}
    </>
  );
};

export default AdminProgressTracking;
