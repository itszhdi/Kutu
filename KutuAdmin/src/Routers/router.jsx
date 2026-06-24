import { Routes, Route } from 'react-router-dom';

import Home from '../Pages/Home/Home';
import Dashboard from '../Pages/Dashboard/Dashboard';
import UserStats from '../Pages/Users/UserStats';
import UserActivity from '../Pages/Users/UserActivity';
import EventStats from '../Pages/Cosmetics/Cosmetics';
import AppData from '../Pages/AppData/AppData';
import BrandsStats from '../Pages/Brands/BrandsStats';
import Reviews from '../Pages/Reviews/Reviews';

import Login from '../Pages/Auth/Login';
import Register from '../Pages/Auth/Register';
import Profile from '../Pages/Profile/Profile';

import ProtectedRoute from './ProtectedRoute';

export default function AppRoutes() {
  return (
    <Routes>

      {/* Публичные роуты */}
      <Route path="/login"    element={<Login />} />
      <Route path="/register" element={<Register />} />

      {/* Защищённые */}
      <Route
        path="/"
        element={
          <ProtectedRoute>
            <Home />
          </ProtectedRoute>
        }
      >
        <Route index                      element={<Dashboard />} />
        <Route path="users"               element={<UserStats />} />
        <Route path="users/:userId"       element={<UserActivity />} />
        <Route path="cosmetics" element={<EventStats />} />
        <Route path="brands"   element={<BrandsStats />} />
        <Route path="reviews"  element={<Reviews />} />
        <Route path="app-data" element={<AppData />} />
        <Route path="profile"  element={<Profile />} />
      </Route>
    </Routes>
  );
}
