import React, { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { useAuth } from '../contexts/AuthContext';
import authService from '../services/authService';
import Button from '../components/common/Button';
import InputField from '../components/common/InputField';
import { Modal, Form, Spinner, InputGroup } from 'react-bootstrap';
import { toast } from 'react-toastify';
import { EnvelopeFill, LockFill, KeyFill, ShieldLockFill, ArrowLeftCircle, PersonCircle } from 'react-bootstrap-icons';

// Validators
const validateRequired = (val) => val && val.trim() !== '';
const validateGmail = (email) => /^[a-zA-Z0-9._%+-]+@gmail\.com$/i.test(email);
const validateNumericPassword =  (password) => 
  /^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{8,}$/.test(password);

const LoginPage = () => {
  const { login, isLoading } = useAuth();
  const navigate = useNavigate();

  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [errors, setErrors] = useState({});

  const [showForgotModal, setShowForgotModal] = useState(false);
  const [forgotStep, setForgotStep] = useState(1);
  const [forgotEmail, setForgotEmail] = useState('');
  const [otpCode, setOtpCode] = useState('');
  const [newPassword, setNewPassword] = useState('');
  const [confirmPassword, setConfirmPassword] = useState('');
  const [forgotLoading, setForgotLoading] = useState(false);

  // Login validation
  const validateForm = () => {
    let temp = {};
    if (!validateRequired(email)) temp.email = 'Email is required';
    else if (!validateGmail(email)) temp.email = 'Email must be a valid Gmail address';
    if (!validateRequired(password)) temp.password = 'Password is required';
    else if (!validateNumericPassword(password)) temp.password = 'Enter New Password';
    setErrors(temp);

    if (Object.keys(temp).length > 0) {
      Object.values(temp).forEach(msg => toast.error(msg));
    }

    return Object.keys(temp).length === 0;
  };

  // Other validations unchanged

  const handleSubmit = async (e) => {
    e.preventDefault();
    if (!validateForm()) return;

    try {
      const success = await login({ email, password });
      if (success) {
        navigate('/');
      } else {
        toast.error('Invalid email or password');
      }
    } catch (err) {
      toast.error('Login failed. Please try again');
    }
  };

  const handleForgotPassword = async (e) => {
    e.preventDefault();

    if (forgotStep === 1) {
      const emailError = validateForgotEmail(forgotEmail);
      if (emailError) {
        toast.error(emailError);
        return;
      }
      setForgotLoading(true);
      try {
        await authService.forgotPassword({ email: forgotEmail });
        toast.success('OTP sent to your email');
        setForgotStep(2);
      } catch {
        toast.error('Failed to send OTP');
      } finally {
        setForgotLoading(false);
      }
    }
    else if (forgotStep === 2) {
      const otpError = validateOtp(otpCode);
      if (otpError) {
        toast.error(otpError);
        return;
      }
      setForgotLoading(true);
      try {
        const result = await authService.verifyOtp({ email: forgotEmail, otpCode });
        if (result.isValid) {
          setForgotStep(3);
        } else {
          toast.error('Invalid or expired OTP');
        }
      } catch {
        toast.error('OTP verification failed');
      } finally {
        setForgotLoading(false);
      }
    }
    else if (forgotStep === 3) {
      const newPwdError = validateNewPassword(newPassword);
      if (newPwdError) {
        toast.error(newPwdError);
        return;
      }
      if (newPassword !== confirmPassword) {
        toast.error('Passwords do not match');
        return;
      }
      setForgotLoading(true);
      try {
        await authService.resetPassword({ email: forgotEmail, otpCode, newPassword });
        toast.success('Password reset successfully');
        setShowForgotModal(false);
        resetForgotForm();
      } catch {
        toast.error('Failed to reset password');
      } finally {
        setForgotLoading(false);
      }
    }
  };

  const validateForgotEmail = (emailVal) => {
    if (!validateRequired(emailVal)) return 'Email is required';
    if (!validateGmail(emailVal)) return 'Email must be a valid Gmail address';
    return '';
  };

  const validateOtp = (otp) => {
    if (!validateRequired(otp)) return 'OTP is required';
    if (!/^\d{6}$/.test(otp)) return 'OTP must be a 6-digit number';
    return '';
  };

  const validateNewPassword = (pwd) => {
    if (!validateRequired(pwd)) return 'New password is required';
    if (!validateNumericPassword(pwd)) return 'Password must be numeric and at least 6 digits';
    return '';
  };

  const resetForgotForm = () => {
    setForgotStep(1);
    setForgotEmail('');
    setOtpCode('');
    setNewPassword('');
    setConfirmPassword('');
  };

  const closeForgotModal = () => {
    setShowForgotModal(false);
    resetForgotForm();
  };

  return (
    <>
      <div className="container d-flex vh-100 justify-content-center align-items-center" style={{ backgroundColor: '#fff7e6' }}>
        <div className="d-flex flex-column align-items-center" style={{ width: '100%' }}>
          {/* Top Icon */}
          <PersonCircle size={60} color="#ff6600" className="mb-2" />
          <div className="card p-4 shadow" style={{ minWidth: '400px', borderTop: '6px solid #ff6600' }}>
            <div className="text-center mb-4">
              <h3 style={{ color: '#e65c00', fontWeight: 'bold' }}>Nirai Tracker Login</h3>
              <p className="text-muted">Sign in to your account</p>
            </div>
            <form onSubmit={handleSubmit} noValidate>
              <Form.Group className="mb-3">
                <Form.Label>Email</Form.Label>
                <InputGroup>
                  <InputGroup.Text style={{ backgroundColor: '#ff6600', color: '#fff' }}><EnvelopeFill /></InputGroup.Text>
                  <Form.Control
                    type="email"
                    value={email}
                    onChange={e => setEmail(e.target.value)}
                    placeholder="Enter Valid Email"
                    isInvalid={!!errors.email}
                    required
                  />
                  <Form.Control.Feedback type="invalid">{errors.email}</Form.Control.Feedback>
                </InputGroup>
              </Form.Group>

              <Form.Group className="mb-3">
                <Form.Label>Password</Form.Label>
                <InputGroup>
                  <InputGroup.Text style={{ backgroundColor: '#ff6600', color: '#fff' }}><LockFill /></InputGroup.Text>
                  <Form.Control
                    type="password"
                    value={password}
                    onChange={e => setPassword(e.target.value)}
                    placeholder="Enter Valid Password"
                    isInvalid={!!errors.password}
                    required
                  />
                  <Form.Control.Feedback type="invalid">{errors.password}</Form.Control.Feedback>
                </InputGroup>
              </Form.Group>

              <div className="d-flex justify-content-between align-items-center mb-3">
                <Button variant="link" onClick={() => setShowForgotModal(true)} style={{ padding: 0, color: '#ff6600' }}>
                  Forgot Password?
                </Button>
              </div>

              <Button type="submit" variant="warning" size="md"
                disabled={isLoading}
                className="w-100 fw-bold rounded-pill"
                style={{ backgroundColor: '#ff6600', border: 'none', fontSize: '1.1rem' }}>
                {isLoading ? (<><Spinner animation="border" size="sm" /> Signing in...</>) : 'Sign In'}
              </Button>
            </form>
          </div>
        </div>
      </div>

      {/* Forgot Password Modal */}
      <Modal show={showForgotModal} onHide={closeForgotModal} backdrop="static" centered>
        <Modal.Header closeButton style={{ backgroundColor: '#ff6600', color: '#fff', borderTopLeftRadius: '8px', borderTopRightRadius: '8px' }}>
          <Modal.Title>
            <KeyFill className="me-2 mb-1" size={28} />
            {forgotStep === 1 ? 'Forgot Password' : forgotStep === 2 ? 'Enter OTP' : 'Reset Password'}
          </Modal.Title>
        </Modal.Header>
        <Form onSubmit={handleForgotPassword}>
          <Modal.Body>
            {forgotStep === 1 && (
              <Form.Group className="mb-3">
                <Form.Label>Email Address</Form.Label>
                <InputGroup>
                  <InputGroup.Text style={{ backgroundColor: '#ff6600', color: '#fff' }}><EnvelopeFill /></InputGroup.Text>
                  <Form.Control
                    type="email"
                    value={forgotEmail}
                    onChange={(e) => setForgotEmail(e.target.value)}
                    placeholder="Enter your Gmail address"
                    required
                  />
                </InputGroup>
                <Form.Text className="text-muted">
                  We'll send a 6-digit OTP to your Gmail address.
                </Form.Text>
              </Form.Group>
            )}

            {forgotStep === 2 && (
              <>
                <p>Please enter the 6-digit OTP sent to <strong>{forgotEmail}</strong></p>
                <Form.Group className="mb-3">
                  <Form.Label>OTP Code</Form.Label>
                  <InputGroup>
                    <InputGroup.Text style={{ backgroundColor: '#ff6600', color: '#fff' }}><KeyFill /></InputGroup.Text>
                    <Form.Control
                      type="text"
                      value={otpCode}
                      onChange={(e) => setOtpCode(e.target.value)}
                      placeholder="Enter 6-digit OTP"
                      maxLength={6}
                      required
                    />
                  </InputGroup>
                </Form.Group>
              </>
            )}

            {forgotStep === 3 && (
              <>
                <Form.Group className="mb-3">
                  <Form.Label>New Password</Form.Label>
                  <InputGroup>
                    <InputGroup.Text style={{ backgroundColor: '#ff6600', color: '#fff' }}><ShieldLockFill /></InputGroup.Text>
                    <Form.Control
                      type="password"
                      value={newPassword}
                      onChange={(e) => setNewPassword(e.target.value)}
                      placeholder="Enter New Password"
                      pattern="^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{8,}$"
                      minLength={6}
                      required
                    />
                  </InputGroup>
                  <Form.Text className="text-muted">Password must be at least 8 characters long and contain both letters and numbers.</Form.Text>
                </Form.Group>
                <Form.Group className="mb-3">
                  <Form.Label>Confirm Password</Form.Label>
                  <InputGroup>
                    <InputGroup.Text style={{ backgroundColor: '#ff6600', color: '#fff' }}><LockFill /></InputGroup.Text>
                    <Form.Control
                      type="password"
                      value={confirmPassword}
                      onChange={(e) => setConfirmPassword(e.target.value)}
                      placeholder="Confirm new password"
                      required
                    />
                  </InputGroup>
                </Form.Group>
              </>
            )}
          </Modal.Body>
          <Modal.Footer>
            <Button variant="outline-secondary" onClick={closeForgotModal} className="rounded-pill px-4 fw-bold me-2">
              <ArrowLeftCircle className="me-1" /> Cancel
            </Button>
            <Button type="submit" disabled={forgotLoading} variant="warning" className="fw-bold rounded-pill px-4"
              style={{ backgroundColor: '#ff6600', border: 'none', fontSize: '1.05rem' }}>
              {forgotLoading && <Spinner animation="border" size="sm" className="me-2" />}
              {forgotStep === 1 && 'Send OTP'}
              {forgotStep === 2 && 'Verify OTP'}
              {forgotStep === 3 && 'Reset Password'}
            </Button>
          </Modal.Footer>
        </Form>
      </Modal>
    </>
  );
};

export default LoginPage;
