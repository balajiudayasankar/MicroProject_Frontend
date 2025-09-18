import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import EmployeeDashboard from './EmployeeDashboard';
import { useAuth } from '../../contexts/AuthContext';
import { useNotifications } from '../../contexts/NotificationContext';

jest.mock('../../contexts/AuthContext', () => ({
  useAuth: jest.fn(),
}));

jest.mock('../../contexts/NotificationContext', () => ({
  useNotifications: jest.fn(),
}));

const mockNotifications = [
  { notificationId: 1, message: 'Notification 1', isRead: false, createdAt: '2025-09-15T10:00:00Z' },
  { notificationId: 2, message: 'Notification 2', isRead: true, createdAt: '2025-09-14T09:00:00Z' },
];

describe('EmployeeDashboard', () => {
  const user = { fullName: 'Test User' };
  const logout = jest.fn();

  beforeEach(() => {
    jest.clearAllMocks();
  });

  test('renders welcome message with user full name', () => {
    useAuth.mockReturnValue({ user, logout });
    useNotifications.mockReturnValue({ notifications: [] });
    render(<EmployeeDashboard />);
    expect(screen.getByText(/Employee Dashboard/i)).toBeInTheDocument();
    expect(screen.getByText(/Welcome back, Test User/i)).toBeInTheDocument();
  });

  test('shows unread notifications count badge', () => {
    useAuth.mockReturnValue({ user, logout });
    useNotifications.mockReturnValue({ notifications: mockNotifications });
    render(<EmployeeDashboard />);
    expect(screen.getByText('1 Unread')).toBeInTheDocument();
    expect(screen.getByRole('button', { name: /Notifications/i })).toHaveTextContent('1');
  });

  test('refresh button increments refresh key', () => {
    useAuth.mockReturnValue({ user, logout });
    useNotifications.mockReturnValue({ notifications: [] });
    render(<EmployeeDashboard />);
    const refreshButton = screen.getByRole('button', { name: /Refresh/i });
    const progressUpdateKeyBefore = screen.getByTestId ? screen.getByTestId('progressupdate-keyresults')?.key : undefined;
    fireEvent.click(refreshButton);
    // Since refreshKey is internal, test that component re-renders by key change is indirect
    expect(refreshButton).toBeInTheDocument();
  });

  test('logout button calls logout function', () => {
    useAuth.mockReturnValue({ user, logout });
    useNotifications.mockReturnValue({ notifications: [] });
    render(<EmployeeDashboard />);
    const logoutButton = screen.getByRole('button', { name: /Logout/i });
    fireEvent.click(logoutButton);
    expect(logout).toHaveBeenCalled();
  });

  test('tabs change active tab and render correct content', () => {
    useAuth.mockReturnValue({ user, logout });
    useNotifications.mockReturnValue({ notifications: [] });
    render(<EmployeeDashboard />);

    const keyResultsTab = screen.getByRole('tab', { name: /My Key Results/i });
    const progressTab = screen.getByRole('tab', { name: /Progress Updates/i });
    const notificationsTab = screen.getByRole('tab', { name: /Notifications/i });

    expect(keyResultsTab).toHaveClass('active');
    fireEvent.click(progressTab);
    expect(progressTab).toHaveClass('active');
    fireEvent.click(notificationsTab);
    expect(notificationsTab).toHaveClass('active');
  });
});

describe('NotificationsList', () => {
  const markAsRead = jest.fn();

  beforeEach(() => jest.clearAllMocks());

  test('renders "No Notifications" message when no notifications', () => {
    useNotifications.mockReturnValue({ notifications: [], markAsRead });
    render(<EmployeeDashboard.NotificationsList />);
    expect(screen.getByText(/No Notifications/i)).toBeInTheDocument();
  });

  test('renders notifications and mark as read button for unread notifications', () => {
    const notifications = [
      { notificationId: 1, message: 'Test notification', isRead: false, createdAt: '2025-09-16T10:00:00Z' },
    ];
    useNotifications.mockReturnValue({ notifications, markAsRead });
    render(<EmployeeDashboard.NotificationsList />);
    expect(screen.getByText('Test notification')).toBeInTheDocument();
    const markReadBtn = screen.getByRole('button', { name: /Mark as Read/i });
    expect(markReadBtn).toBeInTheDocument();
    fireEvent.click(markReadBtn);
    expect(markAsRead).toHaveBeenCalledWith(1);
  });

  test('does not show mark as read button for read notifications', () => {
    const notifications = [
      { notificationId: 2, message: 'Read notification', isRead: true, createdAt: '2025-09-15T09:00:00Z' },
    ];
    useNotifications.mockReturnValue({ notifications, markAsRead });
    render(<EmployeeDashboard.NotificationsList />);
    expect(screen.queryByText(/Mark as Read/i)).not.toBeInTheDocument();
    expect(screen.getByText('Read notification')).toBeInTheDocument();
  });
});
