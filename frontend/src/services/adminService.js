import api from '../utils/apiClient';

const adminService = {
  // User management
  getAllUsers: async () => {
    try {
      const response = await api.get('/admin/users');
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },
  
  getUsersByRole: async (roleName) => {
    try {
      const response = await api.get(`/admin/users/by-role/${roleName}`);
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },
  
  createUser: async (userData) => {
    try {
      const response = await api.post('/admin/users', userData);
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },
  
  updateUser: async (id, userData) => {
    try {
      const response = await api.put(`/admin/users/${id}`, userData);
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },
  
  deleteUser: async (id) => {
    try {
      const response = await api.delete(`/admin/users/${id}`);
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  // Objective management
  getAllObjectives: async () => {
    try {
      const response = await api.get('/admin/objectives');
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  createObjective: async (data) => {
    try {
      const response = await api.post('/admin/objectives', data);
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  updateObjective: async (id, data) => {
    try {
      const response = await api.put(`/admin/objectives/${id}`, data);
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  deleteObjective: async (id) => {
    try {
      const response = await api.delete(`/admin/objectives/${id}`);
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  searchObjectives: async (query) => {
    try {
      const response = await api.get(`/admin/objectives/search?query=${encodeURIComponent(query)}`);
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  // Department & Designation
  getDepartments: async () => {
    try {
      const response = await api.get('/admin/departments');
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  getDesignations: async () => {
    try {
      const response = await api.get('/admin/designations');
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  // Progress tracking
  getPendingObjectives: async () => {
    try {
      const response = await api.get('/admin/progress/pending');
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  approveObjective: async (objectiveId, comments) => {
    try {
      const response = await api.post(`/admin/progress/objectives/${objectiveId}/approve`, { comments });
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  requestRevision: async (objectiveId, comments) => {
    try {
      const response = await api.post(`/admin/progress/objectives/${objectiveId}/revision`, { comments });
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  // History & Reports
  getAdminHistory: async () => {
    try {
      const response = await api.get('/admin/history');
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  // CSV Export methods
  exportCSV: async (startDate = null, endDate = null) => {
    try {
      let url = '/admin/export/csv';
      const params = new URLSearchParams();
      
      if (startDate) params.append('startDate', startDate);
      if (endDate) params.append('endDate', endDate);
      
      if (params.toString()) {
        url += '?' + params.toString();
      }
      
      const response = await api.get(url, { responseType: 'blob' });
      return response;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  exportObjectivesCSV: async (startDate = null, endDate = null) => {
    try {
      let url = '/admin/export/objectives-csv';
      const params = new URLSearchParams();
      
      if (startDate) params.append('startDate', startDate);
      if (endDate) params.append('endDate', endDate);
      
      if (params.toString()) {
        url += '?' + params.toString();
      }
      
      const response = await api.get(url, { responseType: 'blob' });
      return response;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  // New method for filtered objectives
  getFilteredObjectives: async (filters = {}) => {
    try {
      const params = new URLSearchParams();
      
      if (filters.startDate) params.append('startDate', filters.startDate);
      if (filters.endDate) params.append('endDate', filters.endDate);
      if (filters.searchTitle) params.append('searchTitle', filters.searchTitle);
      if (filters.status) params.append('status', filters.status);
      if (filters.page) params.append('page', filters.page);
      if (filters.pageSize) params.append('pageSize', filters.pageSize);

      const response = await api.get(`/admin/objectives/filter?${params.toString()}`);
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },
// Get objectives pending manager completion approval
async getPendingManagerCompletions() {
  try {
    const response = await api.get('/admin/objectives/pending-manager-completion');
    return response.data;
  } catch (error) {
    if (error.response?.data?.message) throw new Error(error.response.data.message);
    throw error;
  }
},

// Approve or reject manager's completion submission
async approveManagerCompletion(objectiveId, data) {
  try {
    const response = await api.post(`/admin/objectives/${objectiveId}/approve-completion`, data);
    return response.data;
  } catch (error) {
    if (error.response?.data?.message) throw new Error(error.response.data.message);
    throw error;
  }
},

// Get completed objectives for admin (history)
async getCompletedObjectivesByAdmin() {
  try {
    const response = await api.get('/admin/objectives/completed');
    return response.data;
  } catch (error) {
    if (error.response?.data?.message) throw new Error(error.response.data.message);
    throw error;
  }
},

// Approve progress update with impact on objective
async approveProgressUpdateWithImpact(progressUpdateId, data) {
  try {
    const response = await api.post(`/admin/progress-updates/${progressUpdateId}/approve-with-impact`, data);
    return response.data;
  } catch (error) {
    if (error.response?.data?.message) throw new Error(error.response.data.message);
    throw error;
  }
},
getPendingProgressUpdates: async () => {
  try {
    const response = await api.get('/admin/objectives/requiring-progress-approval');
    return response.data;
  } catch (error) {
    if (error.response && error.response.data && error.response.data.message) {
      throw new Error(error.response.data.message);
    }
    throw error;
  }
},



// Get objectives requiring admin progress approval
async getObjectivesForProgressApproval() {
  try {
    const response = await api.get('/admin/objectives/requiring-progress-approval');
    return response.data;
  } catch (error) {
    if (error.response?.data?.message) throw new Error(error.response.data.message);
    throw error;
  }
},
};

export default adminService;
