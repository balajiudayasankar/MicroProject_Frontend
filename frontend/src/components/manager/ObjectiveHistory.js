// // components/Manager/ObjectiveHistory.js
// import React, { useState, useEffect } from 'react';
// import objectiveService from '../../services/managerService';
// import { Card, Button, Spinner, Badge, Row, Col, Table, InputGroup, Form, Alert } from 'react-bootstrap';
// import { Trophy, Calendar, Search, ArrowClockwise, CheckCircle, Target, Award, Bullseye } from 'react-bootstrap-icons';
// import { toast } from 'react-toastify';
// import { formatDate, formatDateTime } from '../../utils/formatters';

// const ObjectiveHistory = () => {
//   const [completedObjectives, setCompletedObjectives] = useState([]);
//   const [loading, setLoading] = useState(true);
//   const [searchTerm, setSearchTerm] = useState('');
//   const [filterStatus, setFilterStatus] = useState('all');

//   const fetchCompletedObjectives = async () => {
//     setLoading(true);
//     try {
//       const data = await objectiveService.getCompletedObjectives();
//       setCompletedObjectives(data);
//     } catch (error) {
//       console.error('Error fetching completed objectives:', error);
//       toast.error('Failed to fetch objective history');
//       setCompletedObjectives([]);
//     } finally {
//       setLoading(false);
//     }
//   };

//   useEffect(() => {
//     fetchCompletedObjectives();
//   }, []);

//   const getStatusBadge = (status) => {
//     const variants = {
//       'Completed': 'success',
//       'Approved': 'success',
//       'Archived': 'secondary',
//       'Rejected': 'danger'
//     };
//     const icons = {
//       'Completed': <CheckCircle className="me-1" size={12} />,
//       'Approved': <Award className="me-1" size={12} />,
//       'Archived': <Bullseye className="me-1" size={12} />,
//       'Rejected': <Bullseye className="me-1" size={12} />
//     };
    
//     return (
//       <Badge bg={variants[status] || 'secondary'} className="d-flex align-items-center">
//         {icons[status]}
//         {status}
//       </Badge>
//     );
//   };

//   const getCompletionColor = (percentage) => {
//     if (percentage >= 95) return 'text-success';
//     if (percentage >= 85) return 'text-info';
//     if (percentage >= 75) return 'text-warning';
//     return 'text-danger';
//   };

//   const filteredObjectives = completedObjectives.filter(objective => {
//     const matchesSearch = objective.title.toLowerCase().includes(searchTerm.toLowerCase()) ||
//                          objective.description.toLowerCase().includes(searchTerm.toLowerCase());
    
//     const matchesFilter = filterStatus === 'all' || objective.status.toLowerCase() === filterStatus.toLowerCase();
    
//     return matchesSearch && matchesFilter;
//   });

//   const totalObjectives = completedObjectives.length;
//   const averageCompletion = totalObjectives > 0
//   ? (
//       completedObjectives.reduce(
//         (sum, obj) => sum + (typeof obj.completionPercentage === 'number' && !isNaN(obj.completionPercentage) ? obj.completionPercentage : 0),
//         0
//       ) / totalObjectives
//     ).toFixed(1)
//   : 0;


//   if (loading) {
//     return (
//       <div className="text-center py-5">
//         <Spinner animation="border" />
//         <p className="mt-2">Loading objective history...</p>
//       </div>
//     );
//   }

//   return (
//     <>
//       "<div className="d-flex justify-content-between align-items-center mb-4">
//         <div>
//           <h4>
//             <Trophy className="me-2 text-warning" />
//             Objective History
//           </h4>
//           <p className="text-muted mb-0">
//             Review your completed and approved objectives
//           </p>
//         </div>
//         <Button variant="outline-primary" onClick={fetchCompletedObjectives} size="sm">
//           <ArrowClockwise className="me-2" />
//           Refresh
//         </Button>
//       </div>

//       {/* Statistics Cards */}
//       <Row className="mb-4">
//         <Col md={3}>
//           <Card className="text-center hover-lift">
//             <Card.Body>
//               <Trophy size={32} className="text-warning mb-2" />
//               <h4 className="text-primary">{totalObjectives}</h4>
//               <small className="text-muted">Total Completed</small>
//             </Card.Body>
//           </Card>
//         </Col>
//         <Col md={3}>
//           <Card className="text-center hover-lift">
//             <Card.Body>
//               <CheckCircle size={32} className="text-success mb-2" />
//               <h4 className="text-success">{averageCompletion}%</h4>
//               <small className="text-muted">Average Completion</small>
//             </Card.Body>
//           </Card>
//         </Col>
//         <Col md={3}>
//           <Card className="text-center hover-lift">
//             <Card.Body>
//               <Award size={32} className="text-info mb-2" />
//               <h4 className="text-info">
//                 {completedObjectives.filter(obj => obj.status === 'Approved').length}
//               </h4>
//               <small className="text-muted">Approved</small>
//             </Card.Body>
//           </Card>
//         </Col>
//         <Col md={3}>
//           <Card className="text-center hover-lift">
//             <Card.Body>
//               <Calendar size={32} className="text-primary mb-2" />
//               <h4 className="text-primary">
//                 {completedObjectives.filter(obj => 
//                   new Date(obj.completedDate) >= new Date(new Date().getFullYear(), new Date().getMonth(), 1)
//                 ).length}
//               </h4>
//               <small className="text-muted">This Month</small>
//             </Card.Body>
//           </Card>
//         </Col>
//       </Row>

//       {/* Filters */}
//       <Card className="mb-4">
//         <Card.Body>
//           <Row>
//             <Col md={8}>
//               <InputGroup>
//                 <InputGroup.Text>
//                   <Search />
//                 </InputGroup.Text>
//                 <Form.Control
//                   placeholder="Search objectives by title or description..."
//                   value={searchTerm}
//                   onChange={(e) => setSearchTerm(e.target.value)}
//                 />
//               </InputGroup>
//             </Col>
//             <Col md={4}>
//               <Form.Select
//                 value={filterStatus}
//                 onChange={(e) => setFilterStatus(e.target.value)}
//               >
//                 <option value="all">All Status</option>
//                 <option value="completed">Completed</option>
//                 <option value="approved">Approved</option>
//                 <option value="archived">Archived</option>
//                 <option value="rejected">Rejected</option>
//               </Form.Select>
//             </Col>
//           </Row>
//         </Card.Body>
//       </Card>

//       {/* Objectives History Table */}
//       <Card>
//         <Card.Header>
//           <h5 className="mb-0">
//             <Calendar className="me-2" />
//             Completed Objectives ({filteredObjectives.length})
//           </h5>
//         </Card.Header>
//         <Card.Body>
//           {filteredObjectives.length === 0 ? (
//             <Alert variant="info" className="text-center py-4">
//               <Trophy size={48} className="mb-3 d-block mx-auto" />
//               <h5>No Completed Objectives Found</h5>
//               <p className="mb-0">
//                 {searchTerm || filterStatus !== 'all' 
//                   ? 'Try adjusting your search or filter criteria.'
//                   : 'Complete some objectives to see them here!'}
//               </p>
//             </Alert>
//           ) : (
//             <Table responsive hover>
//               <thead className="table-light">
//                 <tr>
//                   <th>Objective</th>
//                   <th>Period</th>
//                   <th>Status</th>
//                   <th>Completion</th>
//                   <th>Key Results</th>
//                   <th>Completed Date</th>
//                   <th>Duration</th>
//                 </tr>
//               </thead>
//               <tbody>
//                 {filteredObjectives.map((objective) => {
//                   const startDate = new Date(objective.startDate);
//                   const endDate = new Date(objective.endDate);
//                   const completedDate = new Date(objective.completedDate);
//                   const duration = Math.ceil((endDate - startDate) / (1000 * 60 * 60 * 24));
                  
//                   return (
//                     <tr key={objective.objectiveId}>
//                       <td>
//                         <div>
//                           <strong>{objective.title}</strong>
//                           {objective.description && (
//                             <div className="text-muted small mt-1">
//                               {objective.description.length > 80 
//                                 ? objective.description.substring(0, 80) + '...'
//                                 : objective.description}
//                             </div>
//                           )}
//                         </div>
//                       </td>
//                       <td>
//                         <small className="text-muted">
//                           {formatDate(objective.startDate)} <br />
//                           to <br />
//                           {formatDate(objective.endDate)}
//                         </small>
//                       </td>
//                       <td>{getStatusBadge(objective.status)}</td>
//                       <td>
//   <div className="d-flex align-items-center">
//     <span className={`fw-bold me-2 ${getCompletionColor(objective.completionPercentage)}`}>
//       {typeof objective.completionPercentage === 'number' && !isNaN(objective.completionPercentage)
//         ? objective.completionPercentage.toFixed(1)
//         : '0.0'}%
//     </span>
//     <div className="progress flex-grow-1" style={{ height: '6px', width: '60px' }}>
//       <div
//         className="progress-bar bg-success"
//         style={{
//           width: `${typeof objective.completionPercentage === 'number' && !isNaN(objective.completionPercentage)
//             ? objective.completionPercentage
//             : 0}%`
//         }}
//       />
//     </div>
//   </div>
// </td>

//                       <td>
//                         <Badge bg="success" className="me-1">
//                           {objective.completedKeyResults}
//                         </Badge>
//                         <small className="text-muted">of {objective.totalKeyResults}</small>
//                       </td>
//                       <td>
//                         <small>{formatDateTime(objective.completedDate)}</small>
//                       </td>
//                       <td>
//                         <small className="text-muted">{duration} days</small>
//                       </td>
//                     </tr>
//                   );
//                 })}
//               </tbody>
//             </Table>
//           )}
//         </Card.Body>
//       </Card>
//     </>
//   );
// };

// export default ObjectiveHistory;

// components/Manager/ObjectiveHistory.js
import React from 'react';
import { Alert } from 'react-bootstrap';
import { Bullseye } from 'react-bootstrap-icons';

// ObjectiveHistory feature is ON HOLD and disabled for now.
// If you enable again, remove this block and restore the old code.

const ObjectiveHistory = () => (
  <div className="text-center py-5">
    <Bullseye size={56} className="mb-3 text-warning" />
    <h3>Objective History Feature is On Hold</h3>
    <Alert variant="warning" className="mt-3 mx-auto" style={{ maxWidth: 500 }}>
      Please check back later!
    </Alert>
  </div>
);

export default ObjectiveHistory;
