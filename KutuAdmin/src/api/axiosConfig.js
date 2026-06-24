import axios from 'axios';
import i18next from 'i18next';

const api = axios.create({
    baseURL: 'http://localhost:8000/api/v1',
});

export const STATIC_URL = 'http://localhost:8000';

api.interceptors.request.use((config) => {
    const token = localStorage.getItem('token');
    if (token) {
        config.headers.Authorization = `Bearer ${token}`;
    }
    config.headers['Accept-Language'] =
        i18next.language || localStorage.getItem('kutu-lang') || 'ru';
    return config;
});

api.interceptors.response.use(
    (response) => response,
    (error) => {
        if (error.response?.status === 401 && localStorage.getItem('token')) {
            localStorage.removeItem('token');
            localStorage.removeItem('role');
            window.location.href = '/login';
        }
        return Promise.reject(error);
    }
);

export default api;