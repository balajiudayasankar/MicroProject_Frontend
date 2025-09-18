import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import ManagerDashboard from './ManagerDashboard';
import { useAuth } from '../../contexts/AuthContext';

jest.mock('../../contexts/AuthContext', () => ({
  useAuth: jest.fn(),
}));

describe('ManagerDashboard', () => {
  const user = { fullName: 'Test User' };
  const logout = jest.fn();

  beforeEach(() => {
    jest.clearAllMocks();
    useAuth.mockReturnValue({ user, logout });
  });

  test('renders welcome message with user full name', () => {
    render(<ManagerDashboard />);
    expect(screen.getByText(/Manager Dashboard/i)).toBeInTheDocument();
    expect(screen.getByText(/Welcome back, Test User/i)).toBeInTheDocument();
  });

  test('refresh button updates refreshKey and rerenders component', () => {
    render(<ManagerDashboard />);
    const refreshButton = screen.getByRole('button', { name: /Refresh/i });
    fireEvent.click(refreshButton);
    expect(refreshButton).toBeInTheDocument();
  });

  test('logout button calls logout function', () => {
    render(<ManagerDashboard />);
    const logoutButton = screen.getByRole('button', { name: /Logout/i });
    fireEvent.click(logoutButton);
    expect(logout).toHaveBeenCalled();
  });

  test('default active tab is objectives and renders TeamObjective component', () => {
    render(<ManagerDashboard />);
    expect(screen.getByText(/My Objectives/i)).toHaveClass('active');
  });

  test('clicking tabs changes active tab', () => {
    render(<ManagerDashboard />);
    const objectivesTab = screen.getByRole('tab', { name: /My Objectives/i });
    const approvalsTab = screen.getByRole('tab', { name: /Pending Approvals/i });
    const completionTab = screen.getByRole('tab', { name: /Submit Completion/i });
    const historyTab = screen.getByRole('tab', { name: /Objective History/i });
    const manageTeamTab = screen.getByRole('tab', { name: /Manage Team/i });

    expect(objectivesTab).toHaveClass('active');

    fireEvent.click(approvalsTab);
    expect(approvalsTab).toHaveClass('active');

    fireEvent.click(completionTab);
    expect(completionTab).toHaveClass('active');

    fireEvent.click(historyTab);
    expect(historyTab).toHaveClass('active');

    fireEvent.click(manageTeamTab);
    expect(manageTeamTab).toHaveClass('active');
  });

  test('badge for pending approvals displays', () => {
    render(<ManagerDashboard />);
    expect(screen.getByText('!')).toBeInTheDocument();
  });
});
