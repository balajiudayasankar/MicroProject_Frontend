// components/Admin/ObjectiveFilters.js
import React, { useState, useEffect } from 'react';
import { Row, Col, Form, Button, Card, Badge } from 'react-bootstrap';
import { Search, Funnel, X, Calendar } from 'react-bootstrap-icons';

const ObjectiveFilters = ({ onFiltersChange, totalCount = 0 }) => {
  const [filters, setFilters] = useState({
    startDate: '',
    endDate: '',
    searchTitle: '',
    status: ''
  });

  const [showFilters, setShowFilters] = useState(false);

  const handleFilterChange = (field, value) => {
    const newFilters = { ...filters, [field]: value };
    setFilters(newFilters);
    onFiltersChange(newFilters);
  };

  const clearFilters = () => {
    const emptyFilters = {
      startDate: '',
      endDate: '',
      searchTitle: '',
      status: ''
    };
    setFilters(emptyFilters);
    onFiltersChange(emptyFilters);
  };

  const hasActiveFilters = Object.values(filters).some(value => value !== '');

  return (
    <Card className="mb-4 hover-lift">
      <Card.Header className="bg-light">
        <div className="d-flex justify-content-between align-items-center">
          <h6 className="mb-0">
            <Search className="me-2" />
            Search & Filter Objectives
            {totalCount > 0 && (
              <Badge bg="primary" className="ms-2">{totalCount} results</Badge>
            )}
          </h6>
          <Button
            variant="outline-primary"
            size="sm"
            onClick={() => setShowFilters(!showFilters)}
          >
            <Funnel className="me-1" />
            {showFilters ? 'Hide Filters' : 'Show Filters'}
          </Button>
        </div>
      </Card.Header>

      <Card.Body>
        {/* Quick Search */}
        <Row className="mb-3">
          <Col md={8}>
            <Form.Group>
              <div className="position-relative">
                <Form.Control
                  type="text"
                  placeholder="Search objectives by title or description..."
                  value={filters.searchTitle}
                  onChange={(e) => handleFilterChange('searchTitle', e.target.value)}
                  className="ps-5"
                />
                <Search 
                  className="position-absolute" 
                  style={{ left: '15px', top: '50%', transform: 'translateY(-50%)', color: '#6c757d' }}
                  size={16}
                />
              </div>
            </Form.Group>
          </Col>
          <Col md={4}>
            <Form.Group>
              <Form.Select
                value={filters.status}
                onChange={(e) => handleFilterChange('status', e.target.value)}
              >
                <option value="">All Statuses</option>
                <option value="NotStarted">Not Started</option>
                <option value="InProgress">In Progress</option>
                <option value="Completed">Completed</option>
                <option value="OnHold">On Hold</option>
                <option value="Cancelled">Cancelled</option>
              </Form.Select>
            </Form.Group>
          </Col>
        </Row>

        {/* Advanced Filters */}
        {showFilters && (
          <div className="border-top pt-3">
            <Row>
              <Col md={4}>
                <Form.Group className="mb-3">
                  <Form.Label>
                    <Calendar className="me-1" />
                    Start Date From
                  </Form.Label>
                  <Form.Control
                    type="date"
                    value={filters.startDate}
                    onChange={(e) => handleFilterChange('startDate', e.target.value)}
                  />
                  <Form.Text className="text-muted">
                    Objectives starting from this date
                  </Form.Text>
                </Form.Group>
              </Col>
              <Col md={4}>
                <Form.Group className="mb-3">
                  <Form.Label>
                    <Calendar className="me-1" />
                    End Date To
                  </Form.Label>
                  <Form.Control
                    type="date"
                    value={filters.endDate}
                    onChange={(e) => handleFilterChange('endDate', e.target.value)}
                    min={filters.startDate}
                  />
                  <Form.Text className="text-muted">
                    Objectives ending before this date
                  </Form.Text>
                </Form.Group>
              </Col>
              <Col md={4} className="d-flex align-items-end">
                <Form.Group className="mb-3 w-100">
                  <Form.Label>&nbsp;</Form.Label>
                  <div className="d-grid">
                    <Button
                      variant="outline-secondary"
                      onClick={clearFilters}
                      disabled={!hasActiveFilters}
                    >
                      <X className="me-1" />
                      Clear Filters
                    </Button>
                  </div>
                </Form.Group>
              </Col>
            </Row>
          </div>
        )}

        {/* Active Filters Display */}
        {hasActiveFilters && (
          <div className="mt-3 pt-3 border-top">
            <small className="text-muted me-2">Active Filters:</small>
            {filters.searchTitle && (
              <Badge bg="primary" className="me-2">
                Search: "{filters.searchTitle}"
                <Button
                  variant="link"
                  size="sm"
                  className="text-white p-0 ms-1"
                  onClick={() => handleFilterChange('searchTitle', '')}
                >
                  <X size={12} />
                </Button>
              </Badge>
            )}
            {filters.status && (
              <Badge bg="success" className="me-2">
                Status: {filters.status}
                <Button
                  variant="link"
                  size="sm"
                  className="text-white p-0 ms-1"
                  onClick={() => handleFilterChange('status', '')}
                >
                  <X size={12} />
                </Button>
              </Badge>
            )}
            {filters.startDate && (
              <Badge bg="info" className="me-2">
                From: {filters.startDate}
                <Button
                  variant="link"
                  size="sm"
                  className="text-white p-0 ms-1"
                  onClick={() => handleFilterChange('startDate', '')}
                >
                  <X size={12} />
                </Button>
              </Badge>
            )}
            {filters.endDate && (
              <Badge bg="warning" className="me-2">
                To: {filters.endDate}
                <Button
                  variant="link"
                  size="sm"
                  className="text-white p-0 ms-1"
                  onClick={() => handleFilterChange('endDate', '')}
                >
                  <X size={12} />
                </Button>
              </Badge>
            )}
          </div>
        )}
      </Card.Body>
    </Card>
  );
};

export default ObjectiveFilters;
