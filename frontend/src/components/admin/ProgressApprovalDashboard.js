// import React, { useState, useEffect } from 'react';
// import adminService from '../../services/adminService';
// import { Card, Button, Modal, Form, Badge, Row, Col, ProgressBar, Spinner, Alert, Table, Tabs, Tab } from 'react-bootstrap';
// import { ExclamationTriangle , CheckCircle, XCircle, Clock, ArrowClockwise, GraphUp, Person, Calendar, Bullseye } from 'react-bootstrap-icons';
// import { toast } from 'react-toastify';
// import { formatDateTime } from '../../utils/formatters';

// const ProgressApprovalDashboard = () => {
//   const [progressUpdates, setProgressUpdates] = useState([]);
//   const [loading, setLoading] = useState(true);
//   const [modalVisible, setModalVisible] = useState(false);
//   const [impactModalVisible, setImpactModalVisible] = useState(false);
//   const [selectedUpdate, setSelectedUpdate] = useState(null);
//   const [actionType, setActionType] = useState('approve');
//   const [adminComments, setAdminComments] = useState('');
//   const [impactLevel, setImpactLevel] = useState('medium');
//   const [processing, setProcessing] = useState(false);
//   const [activeTab, setActiveTab] = useState('updates');

//   // Fetch just progress updates now (no impact assessments)
//   const fetchProgressData = async () => {
//     setLoading(true);
//     try {
//       const updatesData = await adminService.getPendingProgressUpdates();
//       setProgressUpdates(updatesData);
//     } catch (error) {
//       console.error('Failed to fetch progress data:', error);
//       toast.error('Failed to fetch progress data');
//       setProgressUpdates([]);
//     } finally {
//       setLoading(false);
//     }
//   };

//   useEffect(() => {
//     fetchProgressData();
//     const interval = setInterval(fetchProgressData, 30000);
//     return () => clearInterval(interval);
//   }, []);

//   const openActionModal = (update, action) => {
//     setSelectedUpdate(update);
//     setActionType(action);
//     setAdminComments('');
//     setModalVisible(true);
//   };

//   const openImpactModal = (update) => {
//     setSelectedUpdate(update);
//     setImpactLevel('medium');
//     setAdminComments('');
//     setImpactModalVisible(true);
//   };

//  const handleProgressAction = async (e) => {
//   e.preventDefault();
//   toast.info('Development is currently on hold. This action is temporarily disabled.');
//   setModalVisible(false);
// };


//   const handleImpactAssessment = async (e) => {
//     e.preventDefault();
//     if (!selectedUpdate) return;

//     setProcessing(true);
//     try {
//       await adminService.assessProgressImpact(
//         selectedUpdate.progressUpdateId,
//         impactLevel,
//         adminComments.trim()
//       );
//       toast.success('Impact assessment completed successfully!');
//       fetchProgressData();
//       setImpactModalVisible(false);
//     } catch (error) {
//       console.error('Impact assessment failed:', error);
//       toast.error('Failed to complete impact assessment');
//     } finally {
//       setProcessing(false);
//     }
//   };

//   const getImpactBadge = (impact) => {
//     const variants = {
//       'high': 'danger',
//       'medium': 'warning', 
//       'low': 'success',
//       'critical': 'dark'
//     };
//     return <Badge bg={variants[impact] || 'secondary'}>{impact.toUpperCase()}</Badge>;
//   };

//   const getProgressVariant = (percentage) => {
//     if (percentage >= 80) return 'success';
//     if (percentage >= 50) return 'warning';
//     return 'danger';
//   };

//   const renderProgressUpdates = () => (
//     <div>
//       {progressUpdates.length === 0 ? (
//         <Alert variant="info" className="text-center py-4">
//           <CheckCircle size={48} className="mb-3 d-block mx-auto" />
//           <h5>All progress updates reviewed!</h5>
//           <p className="mb-0">No pending progress updates require your approval.</p>
//         </Alert>
//       ) : (
//         <Row>
//           {progressUpdates.map(update => (
//             <Col lg={6} key={update.progressUpdateId} className="mb-4">
//               <Card className="h-100 shadow-sm hover-lift">
//                 <Card.Header className="bg-primary bg-opacity-10">
//                   <div className="d-flex justify-content-between align-items-center">
//                     <div>
//                       <strong>{update.keyResultTitle}</strong>
//                       <div className="small text-muted d-flex align-items-center mt-1">
//                         <Person className="me-1" size={12} />
//                         {update.updatedBy}
//                       </div>
//                     </div>
//                     <Badge bg="warning">
//                       <Clock className="me-1" size={12} />
//                       Pending Review
//                     </Badge>
//                   </div>
//                 </Card.Header>

//                 <Card.Body>
//                   <div className="mb-3">
//                     <h6 className="text-primary">Progress Update</h6>
//                     <div className="d-flex justify-content-between mb-2">
//                       <span>Current Progress</span>
//                       <span className="fw-bold">{update.currentValue} / {update.targetValue}</span>
//                     </div>
//                     <ProgressBar
//                       now={(update.currentValue / update.targetValue) * 100}
//                       variant={getProgressVariant((update.currentValue / update.targetValue) * 100)}
//                       style={{ height: '8px' }}
//                       className="mb-1"
//                     />
//                     <small className="text-muted">
//                       {Math.round((update.currentValue / update.targetValue) * 100)}% Complete
//                     </small>
//                   </div>

//                   <div className="mb-3">
//                     <div className="small text-muted mb-1">
//                       <Calendar className="me-1" size={12} />
//                       Submitted: {formatDateTime(update.updateDate)}
//                     </div>
//                     <div className="small text-muted">
//                       <Bullseye className="me-1" size={12} />
//                       Objective: {update.objectiveTitle}
//                     </div>
//                   </div>

//                   {update.comments && (
//                     <div className="mb-3">
//                       <h6 className="small text-muted mb-1">Employee Comments:</h6>
//                       <div className="bg-light p-2 rounded">
//                         <small>{update.comments}</small>
//                       </div>
//                     </div>
//                   )}

//                   {update.impactLevel && (
//                     <div className="mb-3">
//                       <span className="small text-muted me-2">Impact Level:</span>
//                       {getImpactBadge(update.impactLevel)}
//                     </div>
//                   )}
//                 </Card.Body>

//                 <Card.Footer className="bg-white border-top-0">
//                   <div className="d-flex gap-2">
//                     <Button
//                       variant="success"
//                       size="sm"
//                       onClick={() => openActionModal(update, 'approve')}
//                       className="flex-fill"
//                     >
//                       <CheckCircle className="me-1" size={14} />
//                       Approve
//                     </Button>
//                     <Button
//                       variant="info"
//                       size="sm"
//                       onClick={() => openImpactModal(update)}
//                       className="flex-fill"
//                     >
//                       <GraphUp className="me-1" size={14} />
//                       Assess Impact
//                     </Button>
//                     <Button
//                       variant="danger"
//                       size="sm"
//                       onClick={() => openActionModal(update, 'reject')}
//                       className="flex-fill"
//                     >
//                       <XCircle className="me-1" size={14} />
//                       Reject
//                     </Button>
//                   </div>
//                 </Card.Footer>
//               </Card>
//             </Col>
//           ))}
//         </Row>
//       )}
//     </div>
//   );

//   // Removed renderImpactAssessments since impactAssessments are no longer fetched

//   if (loading) {
//     return (
//       <div className="text-center py-5">
//         <Spinner animation="border" />
//         <p className="mt-2">Loading progress data...</p>
//       </div>
//     );
//   }

//   return (
//     <>
//       <div className="d-flex justify-content-between align-items-center mb-4">
//         <div>
//           <h4>
//             <GraphUp className="me-2 text-primary" />
//             Advanced Progress Management
//           </h4>
//           <p className="text-muted mb-0">
//             Review progress updates and assess their impact on objectives
//           </p>
//         </div>
//         <Button variant="outline-primary" size="sm" onClick={fetchProgressData}>
//           <ArrowClockwise className="me-2" />
//           Refresh
//         </Button>
//       </div>

//       {/* Statistics Cards */}
//       <Row className="mb-4">
//         <Col md={3}>
//           <Card className="text-center hover-lift">
//             <Card.Body>
//               <Clock size={32} className="text-warning mb-2" />
//               <h4 className="text-warning">{progressUpdates.length}</h4>
//               <small className="text-muted">Pending Reviews</small>
//             </Card.Body>
//           </Card>
//         </Col>
//       </Row>

//       {/* Only one tab for pending updates now */}
//       <Card>
//         <Card.Header>
//           <Tabs
//             activeKey={activeTab}
//             onSelect={(k) => setActiveTab(k)}
//             className="border-0"
//           >
//             <Tab eventKey="updates" title={
//               <span>
//                 <Clock className="me-2" />
//                 Pending Updates ({progressUpdates.length})
//               </span>
//             }>
//             </Tab>
//           </Tabs>
//         </Card.Header>
//         <Card.Body>
//           {activeTab === 'updates' && renderProgressUpdates()}
//         </Card.Body>
//       </Card>

//       {/* Progress Action Modal */}
//       <Modal show={modalVisible} onHide={() => setModalVisible(false)} backdrop="static">
//         <Modal.Header closeButton className={actionType === 'approve' ? 'bg-success text-white' : 'bg-danger text-white'}>
//           <Modal.Title>
//             {actionType === 'approve' ? 'Approve Progress Update' : 'Reject Progress Update'}
//           </Modal.Title>
//         </Modal.Header>
//         <Form onSubmit={handleProgressAction}>
//           <Modal.Body>
//             {selectedUpdate && (
//               <>
//                 <Alert variant={actionType === 'approve' ? 'success' : 'danger'}>
//                   <strong>Progress Update Details:</strong>
//                   <hr className="my-2" />
//                   <div className="small">
//                     <div><strong>Key Result:</strong> {selectedUpdate.keyResultTitle}</div>
//                     <div><strong>Employee:</strong> {selectedUpdate.updatedBy}</div>
//                     <div><strong>Progress:</strong> {selectedUpdate.currentValue} / {selectedUpdate.targetValue}</div>
//                     <div><strong>Submitted:</strong> {formatDateTime(selectedUpdate.updateDate)}</div>
//                   </div>
//                 </Alert>

//                 <Form.Group className="mb-3">
//                   <Form.Label>
//                     {actionType === 'approve' ? 'Admin Comments (Optional)' : 'Rejection Reason (Required)'}
//                   </Form.Label>
//                   <Form.Control
//                     as="textarea"
//                     rows={3}
//                     value={adminComments}
//                     onChange={(e) => setAdminComments(e.target.value)}
//                     placeholder={
//                       actionType === 'approve'
//                         ? 'Add feedback or recognition...'
//                         : 'Explain why this update is being rejected...'
//                     }
//                     required={actionType === 'reject'}
//                   />
//                 </Form.Group>
//               </>
//             )}
//           </Modal.Body>
//           <Modal.Footer>
//             <Button variant="secondary" onClick={() => setModalVisible(false)} disabled={processing}>
//               Cancel
//             </Button>
//             <Button
//               variant={actionType === 'approve' ? 'success' : 'danger'}
//               type="submit"
//               disabled={processing}
//             >
//               {processing ? 'Processing...' : (actionType === 'approve' ? 'Approve' : 'Reject')}
//             </Button>
//           </Modal.Footer>
//         </Form>
//       </Modal>

//       {/* Impact Assessment Modal */}
//       <Modal show={impactModalVisible} onHide={() => setImpactModalVisible(false)} backdrop="static">
//         <Modal.Header closeButton className="bg-info text-white">
//           <Modal.Title>
//             <GraphUp className="me-2" />
//             Assess Progress Impact
//           </Modal.Title>
//         </Modal.Header>
//         <Form onSubmit={handleImpactAssessment}>
//           <Modal.Body>
//             {selectedUpdate && (
//               <>
//                 <div className="mb-3">
//                   <h6>{selectedUpdate.keyResultTitle}</h6>
//                   <p className="text-muted small">{selectedUpdate.objectiveTitle}</p>
//                 </div>

//                 <Form.Group className="mb-3">
//                   <Form.Label>Impact Level</Form.Label>
//                   <Form.Select
//                     value={impactLevel}
//                     onChange={(e) => setImpactLevel(e.target.value)}
//                     required
//                   >
//                     <option value="low">Low - Minimal effect on objective</option>
//                     <option value="medium">Medium - Moderate effect on objective</option>
//                     <option value="high">High - Significant effect on objective</option>
//                     <option value="critical">Critical - Major milestone achieved</option>
//                   </Form.Select>
//                 </Form.Group>

//                 <Form.Group className="mb-3">
//                   <Form.Label>Assessment Comments</Form.Label>
//                   <Form.Control
//                     as="textarea"
//                     rows={3}
//                     value={adminComments}
//                     onChange={(e) => setAdminComments(e.target.value)}
//                     placeholder="Explain the impact of this progress update on the overall objective..."
//                   />
//                 </Form.Group>
//               </>
//             )}
//           </Modal.Body>
//           <Modal.Footer>
//             <Button variant="secondary" onClick={() => setImpactModalVisible(false)} disabled={processing}>
//               Cancel
//             </Button>
//             <Button variant="info" type="submit" disabled={processing}>
//               {processing ? 'Processing...' : 'Complete Assessment'}
//             </Button>
//           </Modal.Footer>
//         </Form>
//       </Modal>
//     </>
//   );
// };

// export default ProgressApprovalDashboard;

import React from 'react';
import { Alert } from 'react-bootstrap';
import { ExclamationTriangle } from 'react-bootstrap-icons';

const ProgressApprovalDashboard = () => {
  return (
    <div className="text-center py-5 my-5" style={{ color: '#ff6600' }}>
      <ExclamationTriangle size={56} className="mb-3" />
      <h2 style={{ color: '#e65c00', fontWeight: '700' }}>Feature Temporarily On Hold</h2>
      <Alert 
        variant="warning" 
        className="mt-4 mx-auto" 
        style={{ maxWidth: 500, backgroundColor: '#fff4e6', borderColor: '#ff6600', color: '#663c00' }}
      >
        The Progress Approval feature is currently in development and temporarily unavailable. Please check back later.
      </Alert>
    </div>
  );
};

export default ProgressApprovalDashboard;

