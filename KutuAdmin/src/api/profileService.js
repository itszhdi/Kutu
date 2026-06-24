import api from './axiosConfig';

export const profileService = {
    getMe:           async ()         => (await api.get('/admin/me')).data,
    updateName:      async (name)     => (await api.put('/admin/me/name', { name })).data,
    updateEmail:     async (new_email) => (await api.put('/admin/me/email', { new_email })).data,
    verifyEmail:     async (verification_code) => (await api.post('/admin/me/verify-email', { verification_code })).data,
    changePassword:  async (old_password, new_password, confirm_password) =>
        (await api.put('/admin/me/password', { old_password, new_password, confirm_password })).data,
};
