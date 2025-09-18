import React, { useState } from 'react';
import { useAuth } from '../../contexts/AuthContext';
import AdminProgressTracking from './AdminProgressTracking';
import ObjectiveManagement from './ObjectiveManagement';
import UserManagement from './UserManagement';
import AdminHistory from './AdminHistory';
import TeamManagement from './TeamManagement';
import ObjectiveApprovalPanel from './ObjectiveApprovalPanel';
import ProgressApprovalDashboard from './ProgressApprovalDashboard';
import adminService from '../../services/adminService';
import { 
  ClipboardData, 
  PersonCircle, 
  Clock, 
  BoxArrowRight, 
  ArrowClockwise, 
  GraphUp, 
  Download, 
  FileEarmarkSpreadsheet,
  People,
  Trophy,
  BarChart // Icon for Visual tab
} from 'react-bootstrap-icons';
import { toast } from 'react-toastify';
import { Button, Dropdown, Modal, Form, Spinner } from 'react-bootstrap';

function DebugWrapper({ Component, ...props }) {
  try {
    if (!Component) {
      console.error('Component is undefined:', props);
      return <div style={{color:'red'}}>Error: Component is undefined</div>;
    }
    return <Component {...props} />;
  } catch (err) {
    console.error('Error rendering component:', err);
    return <div style={{color:'red'}}>Error rendering component: {err.message}</div>;
  }
}

const AdminDashboard = () => {
  const { user, logout } = useAuth();
  const [activeTab, setActiveTab] = useState('progress');
  const [refreshKey, setRefreshKey] = useState(0);

  // Export modal state
  const [showExportModal, setShowExportModal] = useState(false);
  const [exportLoading, setExportLoading] = useState(false);
  const [exportType, setExportType] = useState('full'); // 'full' or 'objectives'
  const [startDate, setStartDate] = useState('');
  const [endDate, setEndDate] = useState('');

  // Handlers
  const handleRefresh = () => {
    setRefreshKey(prev => prev + 1);
  };

  const downloadFile = (blob, filename) => {
    const url = window.URL.createObjectURL(blob);
    const link = document.createElement('a');
    link.href = url;
    link.download = filename;
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
    window.URL.revokeObjectURL(url);
  };

  const handleExport = async () => {
    if (startDate && endDate && new Date(startDate) > new Date(endDate)) {
      toast.error('Start date must be before end date');
      return;
    }

    setExportLoading(true);
    try {
      let response;
      let filename;

      if (exportType === 'full') {
        response = await adminService.exportCSV(startDate || null, endDate || null);
        filename = `okr-full-report-${new Date().toISOString().split('T')[0]}.csv`;
      } else {
        response = await adminService.exportObjectivesCSV(startDate || null, endDate || null);
        filename = `objectives-report-${new Date().toISOString().split('T')[0]}.csv`;
      }

      downloadFile(response.data, filename);
      toast.success('Report exported successfully!');
      setShowExportModal(false);
      resetExportForm();
    } catch (error) {
      console.error('Export failed:', error);
      toast.error(`Failed to export report: ${error.message}`);
    } finally {
      setExportLoading(false);
    }
  };

  const resetExportForm = () => {
    setExportType('full');
    setStartDate('');
    setEndDate('');
  };

  const handleCloseExportModal = () => {
    setShowExportModal(false);
    resetExportForm();
  };

  // CSS classes for active tab styling
  const sidebarItemClass = (tabKey) => 
    `sidebar-item d-flex align-items-center px-3 py-2 mb-2 rounded cursor-pointer ${
      activeTab === tabKey ? 'active-tab' : 'text-secondary hover-orange'
    }`;

  return (
    <>
      <div className="admin-dashboard-wrapper d-flex" style={{ minHeight: '100vh', backgroundColor: '#f9f9f9' }}>
        {/* Sidebar Navigation */}
        <nav 
          className="sidebar bg-white shadow-sm d-flex flex-column justify-content-between" 
          style={{ width: 260, borderRight: '4px solid #ff6600' }}
        >
          <div>
            <div className="sidebar-header text-center py-4" style={{ borderBottom: '1px solid #eee' }}>
              <PersonCircle size={48} color="#ff6600" />
              <h3 className="mt-2" style={{ color: '#e65c00', fontWeight: '700' }}>OKR Admin</h3>
            </div>

            <ul className="list-unstyled mt-4 px-2">
              <li 
                className={sidebarItemClass('progress')} 
                onClick={() => setActiveTab('progress')}
                role="button"
                tabIndex={0}
              >
                <GraphUp size={20} className="me-3" /> Progress Tracking
              </li>
              <li 
                className={sidebarItemClass('objectives')} 
                onClick={() => setActiveTab('objectives')}
                role="button"
                tabIndex={0}
              >
                <ClipboardData size={20} className="me-3" /> Create Objectives
              </li>
              <li 
                className={sidebarItemClass('objective-approvals')} 
                onClick={() => setActiveTab('objective-approvals')}
                role="button"
                tabIndex={0}
              >
                <Trophy size={20} className="me-3" /> Objective Approvals
              </li>
              <li 
                className={sidebarItemClass('progress-approvals')} 
                onClick={() => setActiveTab('progress-approvals')}
                role="button"
                tabIndex={0}
              >
                <GraphUp size={20} className="me-3" /> Progress Approvals
              </li>
              <li 
                className={sidebarItemClass('users')} 
                onClick={() => setActiveTab('users')}
                role="button"
                tabIndex={0}
              >
                <PersonCircle size={20} className="me-3" /> User Management
              </li>
              <li 
                className={sidebarItemClass('teams')} 
                onClick={() => setActiveTab('teams')}
                role="button"
                tabIndex={0}
              >
                <People size={20} className="me-3" /> Team Management
              </li>
              <li 
                className={sidebarItemClass('history')} 
                onClick={() => setActiveTab('history')}
                role="button"
                tabIndex={0}
              >
                <Clock size={20} className="me-3" /> History
              </li>
            </ul>
          </div>

          {/* Bottom controls: Export and User dropdown */}
          <div className="px-3 pb-3">
            <Button 
  variant="outline-success" 
  size="sm" 
  className="w-100 mb-3" 
  onClick={() => {
    toast.info('Progress is on hold');
    setShowExportModal(true);
  }}
  style={{ fontWeight: '600' }}
>
  <Download className="me-2" /> Export Report
</Button>


            <Dropdown drop="up" align="end">
              <Dropdown.Toggle 
                variant="outline-dark" 
                size="sm" 
                className="w-100 text-truncate text-start"
                style={{ fontWeight: '600', whiteSpace: 'nowrap' }}
              >
                Welcome, {user?.fullName}
              </Dropdown.Toggle>
              <Dropdown.Menu>
                <Dropdown.Item onClick={handleRefresh}>
                  <ArrowClockwise className="me-2" /> Refresh Data
                </Dropdown.Item>
                <Dropdown.Divider />
                <Dropdown.Item onClick={logout}>
                  <BoxArrowRight className="me-2" /> Logout
                </Dropdown.Item>
              </Dropdown.Menu>
            </Dropdown>
          </div>
        </nav>

        {/* Main Content Area */}
        <main className="content-area flex-grow-1 p-4" style={{ backgroundColor: '#fff', minHeight: '100vh', overflowY: 'auto' }}>
          {activeTab === 'progress' && (
            <div className="animate-fadeInUp">
              <AdminProgressTracking key={`progress-${refreshKey}`} />
            </div>
          )}
          {activeTab === 'objectives' && (
            <div className="animate-fadeInUp">
              <ObjectiveManagement key={`objectives-${refreshKey}`} />
            </div>
          )}

          {activeTab === 'objective-approvals' && (
            <div className="animate-fadeInUp">
              <ObjectiveApprovalPanel key={`objective-approvals-${refreshKey}`} />
            </div>
          )}
          {activeTab === 'progress-approvals' && (
            <div className="animate-fadeInUp">
              <ProgressApprovalDashboard key={`progress-approvals-${refreshKey}`} />
            </div>
          )}
          {activeTab === 'users' && (
            <div className="animate-fadeInUp">
              <UserManagement key={`users-${refreshKey}`} />
            </div>
          )}
          {activeTab === 'teams' && (
            <div className="animate-fadeInUp">
              <TeamManagement key={`teams-${refreshKey}`} />
            </div>
          )}
          {activeTab === 'history' && (
            <div className="animate-fadeInUp">
              <AdminHistory key={`history-${refreshKey}`} />
            </div>
          )}
        </main>
      </div>

      {/* Export Modal */}
      {/* <Modal show={showExportModal} onHide={handleCloseExportModal} backdrop="static" size="lg">
        <Modal.Header closeButton className="bg-primary text-white" style={{ backgroundColor: '#ff6600' }}>
          <Modal.Title className="d-flex align-items-center">
            <FileEarmarkSpreadsheet className="me-2" />
            Export OKR Report
          </Modal.Title>
        </Modal.Header>
        <Modal.Body>
          <Form>
            <Form.Group className="mb-4">
              <Form.Label><strong>Export Type</strong></Form.Label>
              <div className="mt-2">
                <Form.Check
                  type="radio"
                  id="export-full"
                  name="exportType"
                  label="Full Report (Objectives + Key Results + Progress)"
                  checked={exportType === 'full'}
                  onChange={() => setExportType('full')}
                  className="mb-2"
                />
                <Form.Check
                  type="radio"
                  id="export-objectives"
                  name="exportType"
                  label="Objectives Only Report"
                  checked={exportType === 'objectives'}
                  onChange={() => setExportType('objectives')}
                />
              </div>
            </Form.Group>

            <div className="mb-4">
              <Form.Label><strong>Date Range Filter (Optional)</strong></Form.Label>
              <Form.Row className="d-flex">
                <Form.Group className="me-3" style={{ flex: 1 }}>
                  <Form.Label className="small">Start Date</Form.Label>
                  <Form.Control
                    type="date"
                    value={startDate}
                    onChange={(e) => setStartDate(e.target.value)}
                  />
                  <Form.Text className="text-muted">
                    Filter objectives starting from this date
                  </Form.Text>
                </Form.Group>
                <Form.Group style={{ flex: 1 }}>
                  <Form.Label className="small">End Date</Form.Label>
                  <Form.Control
                    type="date"
                    value={endDate}
                    onChange={(e) => setEndDate(e.target.value)}
                    min={startDate}
                  />
                  <Form.Text className="text-muted">
                    Filter objectives ending before this date
                  </Form.Text>
                </Form.Group>
              </Form.Row>

              {startDate && endDate && new Date(startDate) > new Date(endDate) && (
                <div className="alert alert-warning mt-2">
                  <small>Start date should be before end date</small>
                </div>
              )}
            </div>

            <div className="bg-light p-3 rounded border-gradient" style={{ border: '1px solid #ff6600' }}>
              <h6 className="mb-2 text-gradient-primary" style={{ color: '#e65c00' }}>📋 Export Details:</h6>
              <ul className="mb-0 small" style={{ color: '#444' }}>
                <li><strong>Format:</strong> CSV (Excel compatible)</li>
                <li><strong>Content:</strong> {exportType === 'full' ? 'Objectives, Key Results, Progress Updates' : 'Objectives Only'}</li>
                <li><strong>Date Range:</strong> {startDate && endDate ? `${startDate} to ${endDate}` : 'All data'}</li>
                <li><strong>Estimated Size:</strong> {exportType === 'full' ? 'Medium to Large' : 'Small to Medium'}</li>
              </ul>
            </div>
          </Form>
        </Modal.Body>
        <Modal.Footer>
          <Button 
            variant="secondary" 
            onClick={handleCloseExportModal} 
            disabled={exportLoading}
            className="hover-lift"
          >
            Cancel
          </Button>
          <Button 
            variant="success" 
            onClick={handleExport} 
            disabled={exportLoading || (startDate && endDate && new Date(startDate) > new Date(endDate))}
            className="hover-lift"
          >
            {exportLoading ? (
              <>
                <Spinner animation="border" size="sm" className="me-2" />
                Exporting...
              </>
            ) : (
              <>
                <Download className="me-2" />
                Export CSV
              </>
            )}
          </Button>
        </Modal.Footer>
      </Modal> */}

      {/* Inline CSS for enhanced styling */}
      <style jsx="true">{`
        .sidebar-item {
          font-weight: 600;
          color: #6c757d;
          cursor: pointer;
          transition: background-color 0.25s, color 0.25s;
          user-select: none;
        }
        .sidebar-item:hover,
        .sidebar-item.hover-orange {
          background-color: #fff1e6;
          color: #ff6600;
        }
        .active-tab {
          background-color: #ff6600;
          color: white !important;
          font-weight: 700;
          box-shadow: 0 2px 8px rgb(255 102 0 / 0.6);
        }
        .cursor-pointer {
          cursor: pointer;
        }
        .animate-fadeInUp {
          animation: fadeInUp 0.4s ease forwards;
        }
        @keyframes fadeInUp {
          0% {
            opacity: 0;
            transform: translateY(10px);
          }
          100% {
            opacity: 1;
            transform: translateY(0);
          }
        }
      `}</style>
    </>
  );
};

export default AdminDashboard;
