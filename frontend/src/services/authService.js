import api from '../utils/apiClient';
import { LOCAL_STORAGE_KEYS } from '../utils/constants';

const authService = {
  login: async (credentials) => {
    const res = await api.post('/auth/login', credentials);
    localStorage.setItem(LOCAL_STORAGE_KEYS.TOKEN, res.data.token);
    localStorage.setItem(LOCAL_STORAGE_KEYS.USER, JSON.stringify(res.data.user));
    return res.data;
  },

  logout: () => {
    localStorage.removeItem(LOCAL_STORAGE_KEYS.TOKEN);
    localStorage.removeItem(LOCAL_STORAGE_KEYS.USER);
  },

  getCurrentUser: () => {
    const user = localStorage.getItem(LOCAL_STORAGE_KEYS.USER);
    return user ? JSON.parse(user) : null;
  },

  // Password reset methods
  forgotPassword: async (data) => {
    const res = await api.post('/auth/forgot-password', data);
    return res.data;
  },

  verifyOtp: async (data) => {
    const res = await api.post('/auth/verify-otp', data);
    return res.data;
  },

  resetPassword: async (data) => {
    const res = await api.post('/auth/reset-password', data);
    return res.data;
  },
};

export default authService;
