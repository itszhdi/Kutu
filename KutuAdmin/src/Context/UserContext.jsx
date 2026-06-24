import React, { createContext, useState, useContext, useEffect } from 'react';
import { profileService } from '../api/profileService';

const UserContext = createContext();

export const UserProvider = ({ children }) => {
    const [user, setUser] = useState(null);

    const refreshUser = async () => {
        try {
            const data = await profileService.getMe();
            setUser(data);
        } catch (err) {
            setUser(null);
        }
    };

    useEffect(() => {
        refreshUser();
    }, []);

    return (
        <UserContext.Provider value={{ user, setUser, refreshUser }}>
            {children}
        </UserContext.Provider>
    );
};

export const useUser = () => useContext(UserContext);