import api from '../utils/apiClient';

const userService = {
  getAllUsers: () => api.get('/admin/users').then(res => res.data),
  getUserById: id => api.get(`/admin/users/${id}`).then(res => res.data),
  createUser: data => api.post('/admin/users', data).then(res => res.data),
  updateUser: (id, data) => api.put(`/admin/users/${id}`, data).then(res => res.data),
  deleteUser: id => api.delete(`/admin/users/${id}`),
};

export default userService;
