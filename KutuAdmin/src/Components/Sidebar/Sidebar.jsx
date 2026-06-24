import React from 'react';
import { NavLink } from 'react-router-dom';
import { useTranslation } from 'react-i18next';
import './Sidebar.css';
import { useNavigate } from 'react-router-dom';
import { authService } from '../../api/authService';
// icons
import { GrContactInfo } from "react-icons/gr";
import { GrAggregate } from "react-icons/gr";
import { GrCube } from "react-icons/gr";
import { GrBraille } from "react-icons/gr";
import { GrPieChart } from "react-icons/gr";
import { GrMultiple } from "react-icons/gr";
import { GrLinkPrevious } from "react-icons/gr";
import { GrUser } from "react-icons/gr";


export default function Sidebar() {
  const navigate = useNavigate();
  const { t } = useTranslation();

  const handleLogout = () => {
    authService.logout();
    navigate('/login');
  };

  const profileNavigate = () => {
    navigate('/profile');
  };

  const menuItems = [
    { path: "/",          icon: <GrPieChart />,    label: t('sidebar.dashboard'), end: true },
    { path: "/users",     icon: <GrContactInfo />, label: t('sidebar.users') },
    { path: "/cosmetics", icon: <GrCube />,         label: t('sidebar.products') },
    { path: "/brands",    icon: <GrAggregate />,   label: t('sidebar.brands') },
    { path: "/reviews",   icon: <GrMultiple />,    label: t('sidebar.reviews') },
    { path: "/app-data",  icon: <GrBraille />,     label: t('sidebar.appData') },
  ];

  return (
    <div className="mainSidebarContainer">
      <ul className="ulContainer">
        <h4 className="menu">{t('sidebar.menu')}</h4>

        {menuItems.map((item) => (
          <li key={item.path}>
            <NavLink
              to={item.path}
              end={item.end}
              className={({ isActive }) =>
                isActive ? "liContainer activeItem" : "liContainer"
              }
            >
              {React.cloneElement(item.icon, { className: "sidebarIcons" })}
              <p className="itemName">{item.label}</p>
            </NavLink>
          </li>
        ))}
      </ul>
      <div className="sidebarBottom">
        <div className='adminProfileNavigate' onClick={profileNavigate}>
          <GrUser className='adminProfileNavigateIcon' />
          <p className='adminProfileNavigateText'>{t('sidebar.profile')}</p>
        </div>

        <div className="adminLogOut" onClick={handleLogout}>
          <GrLinkPrevious className="adminLogOutIcon" />
          <p className="adminLogOutText">{t('sidebar.logout')}</p>
        </div>
      </div>

    </div>
  );
}
