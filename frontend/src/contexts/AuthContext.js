import React, { createContext, useContext, useEffect, useState } from 'react';
import {jwtDecode} from 'jwt-decode';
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

  const isTokenExpired = (token) => {
    try {
      const decoded = jwtDecode(token);
      return decoded.exp * 1000 < Date.now(); // exp is in seconds
    } catch (error) {
      return true;
    }
  };
  useEffect(() => {
  if (process.env.NODE_ENV === 'development') {
    localStorage.removeItem(LOCAL_STORAGE_KEYS.TOKEN);
    localStorage.removeItem(LOCAL_STORAGE_KEYS.USER);
  }
}, []);


  useEffect(() => {
    const token = localStorage.getItem(LOCAL_STORAGE_KEYS.TOKEN);
    const userStr = localStorage.getItem(LOCAL_STORAGE_KEYS.USER);

    if (token && userStr) {
      if (isTokenExpired(token)) {
        console.warn('Token expired. Logging out.');
        localStorage.removeItem(LOCAL_STORAGE_KEYS.TOKEN);
        localStorage.removeItem(LOCAL_STORAGE_KEYS.USER);
        setUser(null);
        toast.info('Session expired. Please login again.');
      } else {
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
    localStorage.removeItem(LOCAL_STORAGE_KEYS.TOKEN);
    localStorage.removeItem(LOCAL_STORAGE_KEYS.USER);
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
