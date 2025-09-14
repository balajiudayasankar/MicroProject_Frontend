import React from 'react';

const InputField = ({ label, type = 'text', value, onChange, placeholder, required, error }) => {
  return (
    <div className="mb-3">
      <label className="form-label">{label}{required && '*'}</label>
      {type === 'textarea' ? (
        <textarea
          className={`form-control ${error ? 'is-invalid' : ''}`}
          value={value}
          onChange={(e) => onChange(e.target.value)}
          placeholder={placeholder}
          required={required}
        />
      ) : (
        <input
          type={type}
          className={`form-control ${error ? 'is-invalid' : ''}`}
          value={value}
          onChange={(e) => onChange(e.target.value)}
          placeholder={placeholder}
          required={required}
        />
      )}
      {error && <div className="invalid-feedback">{error}</div>}
    </div>
  );
};

export default InputField;
