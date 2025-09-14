import api from '../utils/apiClient';

const objectiveService = {
  getAllObjectives: () => api.get('/admin/objectives').then(res => res.data),
  createObjective: data => api.post('/admin/objectives', data).then(res => res.data),
  updateObjective: (id, data) => api.put(`/admin/objectives/${id}`, data).then(res => res.data),
  deleteObjective: id => api.delete(`/admin/objectives/${id}`),

  getAssignedObjectives: () => api.get('/manager/objectives').then(res => res.data),
  generateReport: () => api.get('/admin/reports', { responseType: 'blob' }).then(res => res.data),
};

export default objectiveService;
