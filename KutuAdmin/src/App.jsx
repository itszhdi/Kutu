import { useEffect } from 'react';
import { BrowserRouter } from 'react-router-dom';
import { useTranslation } from 'react-i18next';
import './App.css';
import AppRoutes from './Routers/router';
import { UserProvider } from './Context/UserContext';
import { ThemeProvider } from './Context/ThemeContext';
import { ConfirmProvider } from './Components/ConfirmModal/ConfirmModal';

function App() {
  const { i18n } = useTranslation();

  useEffect(() => {
    document.documentElement.lang = i18n.language?.split('-')[0] || 'ru';
  }, [i18n.language]);

  return (
    <div className="App">
      <ThemeProvider>
        <UserProvider>
          <ConfirmProvider>
            <BrowserRouter>
              <AppRoutes />
            </BrowserRouter>
          </ConfirmProvider>
        </UserProvider>
      </ThemeProvider>
    </div>
  );
}

export default App;
