import React from 'react';
import renderer, { act } from 'react-test-renderer';
import { render } from '@testing-library/react';
import App from './App';

import AdminDashboard from './components/admin/AdminDashboard';
import AdminProgressTracking from './components/admin/AdminProgressTracking';
import ObjectiveManagement from './components/admin/ObjectiveManagement';
import UserManagement from './components/admin/UserManagement';
import AdminHistory from './components/admin/AdminHistory';
import TeamManagement from './components/admin/TeamManagement';
import ObjectiveApprovalPanel from './components/admin/ObjectiveApprovalPanel';
import ProgressApprovalDashboard from './components/admin/ProgressApprovalDashboard';

import EmployeeDashboard from './components/employee/EmployeeDashboard';
import ProgressUpdate from './components/employee/ProgressUpdate';

import ManagerDashboard from './components/manager/ManagerDashboard';
import TeamObjective from './components/manager/TeamObjective';
import ObjectiveCompletion from './components/manager/ObjectiveCompletion';
import ObjectiveHistory from './components/manager/ObjectiveHistory';

describe('Snapshots for App and feature components', () => {
  test('App snapshot', () => {
    const tree = renderer.create(<App />).toJSON();
    expect(tree).toMatchSnapshot();
  });

  // Admin components snapshot
  test('AdminDashboard snapshot', () => {
    const tree = renderer.create(<AdminDashboard />).toJSON();
    expect(tree).toMatchSnapshot();
  });

  test('AdminProgressTracking snapshot', () => {
    let tree;
    act(() => {
      tree = renderer.create(<AdminProgressTracking />);
    });
    expect(tree.toJSON()).toMatchSnapshot();
  });

  test('ObjectiveManagement snapshot', () => {
    const tree = renderer.create(<ObjectiveManagement />).toJSON();
    expect(tree).toMatchSnapshot();
  });

  test('UserManagement snapshot', () => {
    const tree = renderer.create(<UserManagement />).toJSON();
    expect(tree).toMatchSnapshot();
  });

  test('AdminHistory snapshot', () => {
    const tree = renderer.create(<AdminHistory />).toJSON();
    expect(tree).toMatchSnapshot();
  });

  test('TeamManagement snapshot', () => {
    const tree = renderer.create(<TeamManagement />).toJSON();
    expect(tree).toMatchSnapshot();
  });

  test('ObjectiveApprovalPanel snapshot', () => {
    const tree = renderer.create(<ObjectiveApprovalPanel />).toJSON();
    expect(tree).toMatchSnapshot();
  });

  test('ProgressApprovalDashboard snapshot', () => {
    const tree = renderer.create(<ProgressApprovalDashboard />).toJSON();
    expect(tree).toMatchSnapshot();
  });

  // Employee components snapshot
  test('EmployeeDashboard snapshot', () => {
    const tree = renderer.create(<EmployeeDashboard />).toJSON();
    expect(tree).toMatchSnapshot();
  });

  test('ProgressUpdate snapshot', () => {
    let tree;
    act(() => {
      tree = renderer.create(<ProgressUpdate />);
    });
    expect(tree.toJSON()).toMatchSnapshot();
  });

  // Manager components snapshot
  test('ManagerDashboard snapshot', () => {
    const tree = renderer.create(<ManagerDashboard />).toJSON();
    expect(tree).toMatchSnapshot();
  });

  test('TeamObjective snapshot', () => {
    const tree = renderer.create(<TeamObjective />).toJSON();
    expect(tree).toMatchSnapshot();
  });

  test('ObjectiveCompletion snapshot', () => {
    const tree = renderer.create(<ObjectiveCompletion />).toJSON();
    expect(tree).toMatchSnapshot();
  });

  test('ObjectiveHistory snapshot', () => {
    const tree = renderer.create(<ObjectiveHistory />).toJSON();
    expect(tree).toMatchSnapshot();
  });
});
