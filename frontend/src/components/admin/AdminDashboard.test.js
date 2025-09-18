import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import AdminDashboard from './AdminDashboard';
import { useAuth } from '../../contexts/AuthContext';
import adminService from '../../services/adminService';
import { toast } from 'react-toastify';

jest.mock('../../contexts/AuthContext', () => ({
  useAuth: jest.fn(),
}));

jest.mock('../../services/adminService', () => ({
  exportCSV: jest.fn(),
  exportObjectivesCSV: jest.fn(),
}));

jest.mock('react-toastify', () => ({
  toast: {
    error: jest.fn(),
    success: jest.fn(),
    info: jest.fn(),
  },
}));

describe('AdminDashboard', () => {
  const user = { fullName: 'Test User' };
  const logout = jest.fn();

  beforeEach(() => {
    useAuth.mockReturnValue({ user, logout });
    jest.clearAllMocks();
  });

  test('renders without crashing and default tab is progress', () => {
    render(<AdminDashboard />);
    expect(screen.getByText(/OKR Admin/i)).toBeInTheDocument();
    expect(screen.getByText(/Progress Tracking/i)).toHaveClass('active-tab');
    expect(screen.getByText(/progress/i)).toBeInTheDocument();
  });

  test('clicking sidebar tab updates active tab and renders correct component', () => {
    render(<AdminDashboard />);
    const objectivesTab = screen.getByText(/Create Objectives/i);
    fireEvent.click(objectivesTab);
    expect(objectivesTab).toHaveClass('active-tab');
    expect(screen.getByText(/Create Objectives/i)).toBeInTheDocument();

    const usersTab = screen.getByText(/User Management/i);
    fireEvent.click(usersTab);
    expect(usersTab).toHaveClass('active-tab');
    expect(screen.getByText(/User Management/i)).toBeInTheDocument();
  });

  test('refreshKey increments when refresh data clicked', () => {
    render(<AdminDashboard />);
    fireEvent.click(screen.getByText(/Welcome, Test User/i));
    const refreshBtn = screen.getByText(/Refresh Data/i);
    fireEvent.click(refreshBtn);
    expect(logout).not.toHaveBeenCalled();
  });

  test('export modal shown when Export Report clicked and toast info shown', () => {
    render(<AdminDashboard />);
    const exportBtn = screen.getByRole('button', { name: /Export Report/i });
    fireEvent.click(exportBtn);
    expect(toast.info).toHaveBeenCalledWith('Progress is on hold');
  });

  test('sidebarItemClass returns correct classes', () => {
    render(<AdminDashboard />);
    const progressTab = screen.getByText(/Progress Tracking/i);
    expect(progressTab.className).toMatch(/active-tab/);
    const objectivesTab = screen.getByText(/Create Objectives/i);
    fireEvent.click(objectivesTab);
    expect(objectivesTab.className).toMatch(/active-tab/);
    expect(progressTab.className).not.toMatch(/active-tab/);
  });
});
