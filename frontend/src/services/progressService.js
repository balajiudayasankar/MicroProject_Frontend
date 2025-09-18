import api from '../utils/apiClient';

const progressService = {
  createKeyResults: (objectiveId, keyResults) => api.post(`/manager/objectives/${objectiveId}/keyresults`, keyResults).then(res => res.data),
  updateKeyResult: (id, data) => api.put(`/manager/keyresults/${id}`, data).then(res => res.data),
  deleteKeyResult: (id) => api.delete(`/manager/keyresults/${id}`),

  getPendingApprovals: () => api.get('/manager/pending-approvals').then(res => res.data),
  approveProgressUpdate: async (id, comments) => {
  try {
    console.log('Approving progress update:', id, comments);
    // Wrap comments inside an object as { comments: comments }
    const response = await api.post(`/manager/progress-updates/${id}/approve`, { comments });
    console.log('Approval response:', response.data);
    return response.data;
  } catch (error) {
    console.error('Approval error:', error);
    console.error('Error response:', error.response?.data);

    // Re-throw with better error message
    if (error.response?.data?.message) {
      throw new Error(error.response.data.message);
    }
    throw error;
  }
},


  rejectProgressUpdate: async (id, comments) => {
  if (!comments || comments.trim() === '') {
    throw new Error('Rejection comments are required');
  }
  try {
    const response = await api.post(`/manager/progress-updates/${id}/reject`, { comments });
    return response.data;
  } catch (error) {
    if (error.response && error.response.data && error.response.data.message) {
      throw new Error(error.response.data.message);
    }
    throw error;
  }
},

  getTeamKeyResults: () => api.get('/manager/team/keyresults').then(res => res.data),

  // Employee endpoints with better error handling
  getAssignedKeyResults: async () => {
    try {
      console.log('Fetching assigned key results...');
      const response = await api.get('/employee/keyresults');
      console.log('Key results response:', response.data);
      return response.data;
    } catch (error) {
      console.error('Error Facing:', error);
      console.error('Error response:', error.response?.data);
      console.error('Error status:', error.response?.status);
      throw error;
    }
  },
  rejectProgressUpdate: async (id, comments) => {
  if (!comments || comments.trim() === '') {
    throw new Error('Rejection comments are required');
  }
  try {
    const response = await api.post(`/manager/progress-updates/${id}/reject`, { comments });
    return response.data;
  } catch (error) {
    if (error.response && error.response.data && error.response.data.message) {
      throw new Error(error.response.data.message);
    }
    throw error;
  }
},
  
  submitProgressUpdate: async (data) => {
    try {
      console.log('Submitting progress update:', data);
      const response = await api.post('/employee/progress-updates', data);
      console.log('Submit response:', response.data);
      return response.data;
    } catch (error) {
      console.error('Submit error:', error);
      console.error('Error response:', error.response?.data);
      throw error;
    }
  },
  
  getMyProgressUpdates: async () => {
    try {
      console.log('Fetching my progress updates...');
      const response = await api.get('/employee/progress-updates');
      console.log('Progress updates response:', response.data);
      return response.data;
    } catch (error) {
      console.error('Progress updates error:', error);
      console.error('Error response:', error.response?.data);
      throw error;
    }
  },
  
};

export default progressService;
