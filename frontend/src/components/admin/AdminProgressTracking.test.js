import React from 'react';
import { render, screen, fireEvent, waitFor } from '@testing-library/react';
import AdminProgressTracking from './AdminProgressTracking';
import adminService from '../../services/adminService';
import { toast } from 'react-toastify';

jest.mock('../../services/adminService', () => ({
  getPendingObjectives: jest.fn(),
}));

jest.mock('react-toastify', () => ({
  toast: {
    error: jest.fn(),
    success: jest.fn(),
  },
}));

const mockObjectives = [
  {
    adminProgressId: 1,
    objectiveTitle: 'Objective 1',
    managerName: 'Manager A',
    description: 'Description 1',
    status: 'In Progress',
    createdAt: '2025-09-01T12:00:00Z',
    completionPercentage: 80,
  },
  {
    adminProgressId: 2,
    objectiveTitle: 'Objective 2',
    managerName: 'Manager B',
    description: 'Description 2',
    status: 'Pending',
    createdAt: '2025-09-02T12:00:00Z',
    completionPercentage: 40,
  },
  {
    adminProgressId: 3,
    objectiveTitle: 'Objective 3',
    managerName: 'Manager A',
    description: 'Description 3',
    status: 'Completed',
    createdAt: '2025-09-03T12:00:00Z',
    completionPercentage: 20,
  },
];

describe('AdminProgressTracking', () => {
  beforeEach(() => {
    jest.clearAllMocks();
  });

  test('renders loading spinner initially', async () => {
    adminService.getPendingObjectives.mockReturnValue(new Promise(() => {}));
    render(<AdminProgressTracking />);
    expect(screen.getByText(/Loading objectives.../i)).toBeInTheDocument();
  });

  test('renders error alert if fetch fails', async () => {
    adminService.getPendingObjectives.mockRejectedValue(new Error('Network error'));
    render(<AdminProgressTracking />);
    await waitFor(() =>
      expect(toast.error).toHaveBeenCalledWith('Failed to fetch objectives')
    );
    expect(screen.getByText(/Failed to fetch objectives. Please try again./i)).toBeInTheDocument();
  });

  test('fetches and displays objectives on mount', async () => {
    adminService.getPendingObjectives.mockResolvedValue(mockObjectives);
    render(<AdminProgressTracking />);
    await waitFor(() => {
      expect(screen.getByText('Manager Progress Tracking')).toBeInTheDocument();
    });
    expect(screen.getByText('Objective 1')).toBeInTheDocument();
    expect(screen.getByText('Objective 2')).toBeInTheDocument();
  });

  test('filters objectives by search title', async () => {
    adminService.getPendingObjectives.mockResolvedValue(mockObjectives);
    render(<AdminProgressTracking />);
    await waitFor(() => screen.getByText('Objective 1'));

    const searchInput = screen.getByPlaceholderText('Search objectives...');
    fireEvent.change(searchInput, { target: { value: '2' } });

    expect(screen.queryByText('Objective 1')).not.toBeInTheDocument();
    expect(screen.getByText('Objective 2')).toBeInTheDocument();
  });

  test('filters objectives by selected manager', async () => {
    adminService.getPendingObjectives.mockResolvedValue(mockObjectives);
    render(<AdminProgressTracking />);
    await waitFor(() => screen.getByText('Objective 1'));

    const managerSelect = screen.getByLabelText('Filter by Manager');
    fireEvent.change(managerSelect, { target: { value: 'Manager A' } });

    expect(screen.getByText('Objective 1')).toBeInTheDocument();
    expect(screen.getByText('Objective 3')).toBeInTheDocument();
    expect(screen.queryByText('Objective 2')).not.toBeInTheDocument();
  });

  test('shows no objectives message if none match filters', async () => {
    adminService.getPendingObjectives.mockResolvedValue(mockObjectives);
    render(<AdminProgressTracking />);
    await waitFor(() => screen.getByText('Objective 1'));

    const managerSelect = screen.getByLabelText('Filter by Manager');
    fireEvent.change(managerSelect, { target: { value: 'Non-existent Manager' } });

    expect(screen.getByText(/No objectives match search or filter criteria/i)).toBeInTheDocument();
  });

  test('pagination next and previous buttons work', async () => {
    const manyObjectives = Array(12).fill(null).map((_, i) => ({
      adminProgressId: i + 1,
      objectiveTitle: `Obj ${i + 1}`,
      managerName: 'Manager A',
      description: `Description ${i + 1}`,
      status: 'In Progress',
      createdAt: '2025-09-01T12:00:00Z',
      completionPercentage: 50,
    }));
    adminService.getPendingObjectives.mockResolvedValue(manyObjectives);

    render(<AdminProgressTracking />);
    await waitFor(() => screen.getByText('Obj 1'));

    expect(screen.getByText('Obj 5')).toBeInTheDocument();
    expect(screen.queryByText('Obj 6')).not.toBeInTheDocument();

    const nextBtn = screen.getByRole('button', { name: /Next/i });
    fireEvent.click(nextBtn);

    expect(screen.getByText('Obj 6')).toBeInTheDocument();
    expect(screen.queryByText('Obj 1')).not.toBeInTheDocument();

    const prevBtn = screen.getByRole('button', { name: /Previous/i });
    fireEvent.click(prevBtn);

    expect(screen.getByText('Obj 1')).toBeInTheDocument();
    expect(screen.queryByText('Obj 6')).not.toBeInTheDocument();
  });

  test('toggles visualization view', async () => {
    adminService.getPendingObjectives.mockResolvedValue(mockObjectives);
    render(<AdminProgressTracking />);
    await waitFor(() => screen.getByText('Manager Progress Tracking'));

    const toggleButton = screen.getByRole('button', { name: /Show Visualization/i });
    fireEvent.click(toggleButton);

    expect(screen.getByRole('img', { hidden: true }) || screen.getByText(/Objective Completion %/i)).toBeInTheDocument();

    fireEvent.click(toggleButton);
    expect(screen.getByText('Objective 1')).toBeInTheDocument();
  });

  test('progress bar variant function returns correct variant', () => {
    const { getProgressVariant } = require('./AdminProgressTracking');
    expect(getProgressVariant(10)).toBe('danger');
    expect(getProgressVariant(30)).toBe('warning');
    expect(getProgressVariant(60)).toBe('orange');
    expect(getProgressVariant(90)).toBe('success');
  });
});
