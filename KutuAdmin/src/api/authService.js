import api from './axiosConfig';

export const isAuthenticated = () => {
    return !!localStorage.getItem('token');
};

export const isAdmin = () => {
    return localStorage.getItem('role') === 'ADMIN';
};

export const authService = {
    register: async (name, email, password) => {
        const response = await api.post('/admin/sign-up', { name, email, password });
        return response.data;
    },

    login: async (email, password) => {
        const response = await api.post('/admin/sign-in', { email, password });
        
        const token = response.data.access_token; 
        
        if (token) {
            localStorage.setItem('token', token);
            localStorage.setItem('role', 'ADMIN'); 
        }
        return response.data;
    },

    logout: () => {
        localStorage.removeItem('token');
        localStorage.removeItem('role');
    }
};