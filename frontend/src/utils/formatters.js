export const formatDate = (dateString) => {
  const date = new Date(dateString);
  return date.toLocaleDateString();
};

export const formatDateTime = (dateString) => {
  const date = new Date(dateString);
  return date.toLocaleString();
};

export const formatProgress = (current, target) => {
  if (!target) return '0%';
  return `${Math.round((current / target) * 100)}%`;
};
