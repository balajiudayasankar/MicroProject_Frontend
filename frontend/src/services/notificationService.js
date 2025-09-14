import api from '../utils/apiClient';

const notificationService = {
  getMyNotifications: () => api.get('/employee/notifications').then(res => res.data),
  markAsRead: (id) => api.put(`/employee/notifications/${id}/read`),
  sendNotification: (data) => api.post('/notification', data),
  checkOverdueTasks: () => api.post('/notification/check-overdue'),
};

export default notificationService;
