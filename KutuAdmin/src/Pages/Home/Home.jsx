import React from 'react';
import Sidebar from '../../Components/Sidebar/Sidebar';
import HomeRightbar from '../../Components/HomeRightbar/HomeRightbar';
import './Home.css';

export default function Home() {
  return (
    <div className='mainHomeContainer'>
      <Sidebar />
      <div className="HomeRightbar">
        <HomeRightbar />
      </div>
    </div>
  )
}
