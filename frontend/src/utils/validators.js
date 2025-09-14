export const validateEmail = (email) => {
  const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  return re.test(String(email).toLowerCase());
};

export const validatePassword = (password) => {
  return password.length >= 6 && /^\d+$/.test(password); // numeric only and min 6
};

export const validateRequired = (value) => {
  return value && value.trim().length > 0;
};
