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
};

export default authService;
