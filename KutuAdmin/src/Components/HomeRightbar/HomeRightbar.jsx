import React from 'react';
import { Outlet } from 'react-router-dom';
import Navbar from '../Navbar/Navbar';
import './homeRightbar.css';

export default function HomeRightbar() {
  return (
    <div className='mainHomeRightbar'>
      <Navbar />
      <div className="content-area" style={{ padding: '20px' }}>
         <Outlet /> 
      </div>
    </div>
  )
}