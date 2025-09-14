import React from 'react';
import { Modal as BootstrapModal } from 'react-bootstrap';

const Modal = ({ isOpen, onClose, title, children, size = 'md' }) => {
  return (
    <BootstrapModal show={isOpen} onHide={onClose} size={size}>
      <BootstrapModal.Header closeButton>
        <BootstrapModal.Title>{title}</BootstrapModal.Title>
      </BootstrapModal.Header>
      <BootstrapModal.Body>{children}</BootstrapModal.Body>
    </BootstrapModal>
  );
};

export default Modal;
