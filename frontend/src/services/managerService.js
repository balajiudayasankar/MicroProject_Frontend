import api from '../utils/apiClient';

const managerService = {
  // Objectives
  getAssignedObjectives: async () => {
    try {
      const response = await api.get('/manager/objectives');
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },
  
  // Team Management Methods
  getMyTeam: async () => {
    try {
      const response = await api.get('/manager/team/members');
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  getAllAvailableEmployees: async () => {
    try {
      const response = await api.get('/manager/available-employees');
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  addEmployeeToTeam: async (employeeId) => {
    try {
      const response = await api.post(`/manager/team/add/${employeeId}`);
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  removeEmployeeFromTeam: async (employeeId) => {
    try {
      const response = await api.delete(`/manager/team/remove/${employeeId}`);
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },
  
  // Progress Management
  getPendingApprovals: async () => {
    try {
      const response = await api.get('/manager/pending-approvals');
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  approveProgressUpdate: async (id, comments) => {
    try {
      const response = await api.post(`/manager/progress-updates/${id}/approve`, { comments });
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  rejectProgressUpdate: async (id, comments) => {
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
  
  // Key Results
  createKeyResults: async (objectiveId, keyResults) => {
    try {
      const response = await api.post(`/manager/objectives/${objectiveId}/keyresults`, keyResults);
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  getTeamKeyResults: async () => {
    try {
      const response = await api.get('/manager/keyresults');
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },
  // New Endpoint: Submit objective completion for admin approval
async submitObjectiveCompletion(objectiveId, completionNotes) {
  try {
    const payload = { completionNotes };  // Wrap in object
    const response = await api.post(`/manager/objectives/${objectiveId}/submit-completion`, payload);
    return response.data;
  } catch (error) {
    if (error.response?.data?.message) throw new Error(error.response.data.message);
    throw error;
  }
},


// Get active objectives (excluding completed)
async getActiveObjectives() {
  try {
    const response = await api.get('/manager/objectives/active');
    return response.data;
  } catch (error) {
    if (error.response?.data?.message) throw new Error(error.response.data.message);
    throw error;
  }
},

// Get completed objectives (history)
async getCompletedObjectives() {
  try {
    const response = await api.get('/manager/objectives/history');
    return response.data;
  } catch (error) {
    if (error.response?.data?.message) throw new Error(error.response.data.message);
    throw error;
  }
},

// Get pending approvals (submitted completion awaiting admin)
async getPendingCompletionApprovals() {
  try {
    const response = await api.get('/manager/objectives/pending-approval');
    return response.data;
  } catch (error) {
    if (error.response?.data?.message) throw new Error(error.response.data.message);
    throw error;
  }
},
getTeamOverview: async () => {
  try {
    const response = await api.get('/admin/team/overview');
    return response.data;
  } catch (error) {
    if (error.response?.data?.message) throw new Error(error.response.data.message);
    throw error;
  }
},

};

export default managerService;
