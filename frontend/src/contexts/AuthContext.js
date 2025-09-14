import React, { createContext, useContext, useEffect, useState } from 'react';
import authService from '../services/authService';
import { LOCAL_STORAGE_KEYS } from '../utils/constants';
import { toast } from 'react-toastify';

const AuthContext = createContext();

export const useAuth = () => {
  return useContext(AuthContext);
};

export const AuthProvider = ({ children }) => {
  const [user, setUser] = useState(null);
  const [isLoading, setLoading] = useState(true);

  useEffect(() => {
    const token = localStorage.getItem(LOCAL_STORAGE_KEYS.TOKEN);
    const userStr = localStorage.getItem(LOCAL_STORAGE_KEYS.USER);
    
    if (token && userStr) {
      try {
        const parsedUser = JSON.parse(userStr);
        console.log("Loaded user role:", parsedUser.role);
        setUser(parsedUser);
      } catch (error) {
        console.error('Error parsing user from localStorage:', error);
        localStorage.removeItem(LOCAL_STORAGE_KEYS.TOKEN);
        localStorage.removeItem(LOCAL_STORAGE_KEYS.USER);
      }
    }
    setLoading(false);
  }, []);

  const login = async (credentials) => {
    try {
      setLoading(true);
      const response = await authService.login(credentials);
      setUser(response.user);
      toast.success('Login successful!');
      return true;
    } catch (error) {
      toast.error(error.response?.data?.message || 'Login failed');
      return false;
    } finally {
      setLoading(false);
    }
  };

  const logout = () => {
    authService.logout();
    setUser(null);
    toast.info('Logged out.');
  };

  const value = {
    user,
    isLoading,
    login,
    logout,
    isAuthenticated: Boolean(user && localStorage.getItem(LOCAL_STORAGE_KEYS.TOKEN)),
  };

  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>;
};
