// src/main.jsx
import { StrictMode } from 'react';
import { createRoot } from 'react-dom/client';
// Bootstrap a telepített npm csomagból (a menü összecsukásához a JS is kell)
import 'bootstrap/dist/css/bootstrap.min.css';
import 'bootstrap/dist/js/bootstrap.bundle.min.js';
import App from './App.jsx';

createRoot(document.getElementById('root')).render(
  <StrictMode>
    <App />
  </StrictMode>
);
