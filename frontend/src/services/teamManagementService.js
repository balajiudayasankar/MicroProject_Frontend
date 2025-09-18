// services/teamManagementService.js
import api from '../utils/apiClient';

const teamManagementService = {
  // Team Overview & Statistics
  getTeamOverview: async () => {
    try {
      const response = await api.get('/teammanagement/overview');
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  getTeamStatistics: async () => {
    try {
      const response = await api.get('/admin/team/statistics');
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  // Manager Management
  getAllManagersWithTeams: async () => {
    try {
      const response = await api.get('/teammanagement/managers');
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  getManagerWithTeam: async (managerId) => {
    try {
      const response = await api.get(`/teammanagement/managers/${managerId}`);
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  getEmployeesByManager: async (managerId) => {
    try {
      const response = await api.get(`/teammanagement/managers/${managerId}/employees`);
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  // Employee Management
  getUnassignedEmployees: async () => {
    try {
      const response = await api.get('/teammanagement/employees/unassigned');
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  getManagersByEmployee: async (employeeId) => {
    try {
      const response = await api.get(`/teammanagement/employees/${employeeId}/managers`);
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  // Role Management
  getPromotionEligibleEmployees: async () => {
    try {
      const response = await api.get('/admin/employees/promotion-eligible');
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  getDemotionEligibleManagers: async () => {
    try {
      const response = await api.get('/admin/managers/demotion-eligible');
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  promoteEmployeeToManager: async (userId, notes = null) => {
    try {
      const response = await api.post('/teammanagement/promote-to-manager', {
        userId,
        notes
      });
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  demoteManagerToEmployee: async (managerId, reason = null) => {
    try {
      const response = await api.post(`/teammanagement/demote-to-employee/${managerId}`, {
        reason
      });
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  // Team Assignments
  assignEmployeesToManager: async (managerId, employeeIds, notes = null) => {
    try {
      const response = await api.post('/teammanagement/assign-employees', {
        managerId,
        employeeIds,
        notes
      });
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  unassignEmployeeFromManager: async (managerTeamId, reason = null) => {
    try {
      const response = await api.post(`/teammanagement/unassign-employee/${managerTeamId}`, {
        reason
      });
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  reassignEmployee: async (employeeId, fromManagerId, toManagerId, notes = null) => {
    try {
      const response = await api.post('/teammanagement/reassign-employee', {
        employeeId,
        fromManagerId,
        toManagerId,
        notes
      });
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  },

  quickAssignEmployee: async (managerId, employeeId, notes = null) => {
    try {
      const response = await api.post('/admin/team/quick-assign', {
        managerId,
        employeeId,
        notes
      });
      return response.data;
    } catch (error) {
      if (error.response && error.response.data && error.response.data.message) {
        throw new Error(error.response.data.message);
      }
      throw error;
    }
  }
};

export default teamManagementService;
