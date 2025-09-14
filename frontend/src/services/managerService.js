import api from '../utils/apiClient';

const managerService = {
  // Existing methods...
  getAssignedObjectives: () => api.get('/manager/objectives').then(res => res.data),
  
  // Team Management Methods
  getMyTeam: () => api.get('/manager/team/members').then(res => res.data),
  getAllAvailableEmployees: () => api.get('/manager/available-employees').then(res => res.data),
  addEmployeeToTeam: (employeeId) => api.post(`/manager/team/add/${employeeId}`).then(res => res.data),
  removeEmployeeFromTeam: (employeeId) => api.delete(`/manager/team/remove/${employeeId}`).then(res => res.data),
  
  // Progress Management
  getPendingApprovals: () => api.get('/manager/pending-approvals').then(res => res.data),
  approveProgressUpdate: (id, comments) => api.post(`/manager/progress-updates/${id}/approve`, comments).then(res => res.data),
  rejectProgressUpdate: (id, comments) => api.post(`/manager/progress-updates/${id}/reject`, comments).then(res => res.data),
  
  // Key Results
  createKeyResults: (objectiveId, keyResults) => api.post(`/manager/objectives/${objectiveId}/keyresults`, keyResults).then(res => res.data),
};

export default managerService;
