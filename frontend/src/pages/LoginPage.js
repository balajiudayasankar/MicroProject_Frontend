import React, { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { useAuth } from '../contexts/AuthContext';
import Button from '../components/common/Button';
import InputField from '../components/common/InputField';
import { validateEmail, validatePassword, validateRequired } from '../utils/validators';

const LoginPage = () => {
  const { login, isLoading } = useAuth();
  const navigate = useNavigate();

  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [errors, setErrors] = useState({});

  const validateForm = () => {
    let temp = {};
    if (!validateRequired(email)) temp.email = 'Email is required';
    else if (!validateEmail(email)) temp.email = 'Invalid email format';
    if (!validateRequired(password)) temp.password = 'Password is required';
    else if (!validatePassword(password)) temp.password = 'Password must be numeric and at least 6 digits';
    setErrors(temp);
    return Object.keys(temp).length === 0;
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    if (!validateForm()) return;

    const success = await login({ email, password });
    if (success) {
      navigate('/'); // Redirect handled by AppRoutes
    }
  };

  return (
    <div className="container d-flex vh-100 justify-content-center align-items-center">
      <div className="card p-4" style={{ minWidth: '360px' }}>
        <h3 className="mb-4">Sign In</h3>
        <form onSubmit={handleSubmit} noValidate>
          <InputField
            label="Email"
            type="email"
            value={email}
            onChange={setEmail}
            required
            error={errors.email}
          />
          <InputField
            label="Password"
            type="password"
            value={password}
            onChange={setPassword}
            required
            error={errors.password}
          />
          <Button type="submit" variant="primary" size="md" disabled={isLoading} className="w-100">
            {isLoading ? 'Signing in...' : 'Sign In'}
          </Button>
        </form>
      </div>
    </div>
  );
};

export default LoginPage;
