import api from './axiosConfig';

export const adminService = {
    // ─── ПОЛЬЗОВАТЕЛИ ────────────────────────────────────────────────
    getAllUsers:      async ()         => (await api.get('/admin/users')).data,
    deleteUser:      async (id)        => await api.delete(`/admin/users/${id}`),
    blockUser:       async (id)        => await api.put(`/admin/users/block/${id}`),

    // ─── БРЕНДЫ ──────────────────────────────────────────────────────
    getAllBrands:    async ()           => (await api.get('/admin/brands')).data,
    createBrand:    async (data)        => (await api.post('/admin/brands', data)).data,
    updateBrand:    async (id, data)    => (await api.put(`/admin/brands/${id}`, data)).data,
    deleteBrand:    async (id)          => await api.delete(`/admin/brands/${id}`),

    // ─── КОСМЕТИКА ───────────────────────────────────────────────────
    getAllCosmetics: async ()           => (await api.get('/admin/cosmetics')).data,
    createCosmetic: async (data)        => (await api.post('/admin/cosmetics', data)).data,
    updateCosmetic: async (id, data)    => (await api.put(`/admin/cosmetics/${id}`, data)).data,
    deleteCosmetic: async (id)          => await api.delete(`/admin/cosmetics/${id}`),
    updateCosmeticPhoto: async (id, file) => {
        const fd = new FormData();
        fd.append('file', file);
        return (await api.post(`/admin/cosmetics/${id}/photo`, fd)).data;
    },

    // ─── ТИПЫ ────────────────────────────────────────────────────────
    getAllTypes:     async ()           => (await api.get('/admin/types')).data,
    createType:     async (data)        => (await api.post('/admin/types', data)).data,

    // ─── ОТЗЫВЫ ──────────────────────────────────────────────────────
    getAllReviews:   async ()           => (await api.get('/admin/reviews')).data,
    deleteReview:   async (id)          => await api.delete(`/admin/reviews/${id}`),

    // ─── СТАТЬИ ──────────────────────────────────────────────────────
    getAllArticles:  async ()           => (await api.get('/admin/articles')).data,
    createArticle:  async (data)        => (await api.post('/admin/articles', data)).data,
    updateArticle:  async (id, data)    => (await api.put(`/admin/articles/${id}`, data)).data,

    // ─── ПОЛИТИКИ ────────────────────────────────────────────────────
    getAllPolicies:  async ()           => (await api.get('/admin/policies')).data,
    updatePolicy:   async (id, data)    => (await api.put(`/admin/policies/${id}`, data)).data,

    // ─── КАТЕГОРИИ (публичный эндпоинт для кросс-референса) ──────────
    getAllCategories: async ()          => (await api.get('/cosmetics/all-categories')).data,

    // ─── ПРОФИЛЬ АДМИНИСТРАТОРА ───────────────────────────────────────
    getMe:           async ()          => (await api.get('/admin/me')).data,

    // ─── АКТИВНОСТЬ ПОЛЬЗОВАТЕЛЯ ─────────────────────────────────────
    getUserActivity: async (id)        => (await api.get(`/admin/users/${id}/activity`)).data,

    // ─── МАГАЗИНЫ (ИНТЕГРАЦИЯ) ────────────────────────────────────────
    getShops:            async ()          => (await api.get('/admin/shops')).data,
    uploadShopPhoto:     async (shopKey, formData) => (await api.post(`/admin/shops/${shopKey}/photo`, formData, { headers: { 'Content-Type': 'multipart/form-data' } })).data,
    startShopImport:     async (shopKey)   => (await api.post(`/admin/shops/${shopKey}/import`)).data,
    getImportStatus:     async (jobId)     => (await api.get(`/admin/shops/import/${jobId}`)).data,

    // ─── АНАЛИТИКА (legacy) ───────────────────────────────────────────
    getAnalyticsKpis:               async () => (await api.get('/admin/analytics/kpis')).data,
    getAdherenceVsImprovement:      async () => (await api.get('/admin/analytics/adherence-vs-improvement')).data,
    getRecommendationEffectiveness: async () => (await api.get('/admin/analytics/recommendation-effectiveness')).data,
    getFeatureUsage:                async () => (await api.get('/admin/analytics/feature-usage')).data,
    getRoutineCompletionTrend:      async () => (await api.get('/admin/analytics/routine-completion-trend')).data,
    getScanTrend:                   async () => (await api.get('/admin/analytics/scan-trend')).data,
    getSkinScoreTrend:              async () => (await api.get('/admin/analytics/skin-score-trend')).data,

    // ─── АНАЛИТИКА (extended) ─────────────────────────────────────────
    getAnalyticsKpisExtended:       async (w = 90) => (await api.get('/admin/analytics/kpis-extended',              { params: { window_days: w } })).data,
    getDemographics:                async (w = 90) => (await api.get('/admin/analytics/demographics',               { params: { window_days: w } })).data,
    getSkinConditions:              async ()       => (await api.get('/admin/analytics/skin-conditions')).data,
    getSkincareScanCorrelation:     async (w = 90) => (await api.get('/admin/analytics/skincare-scan-correlation',  { params: { window_days: w } })).data,
    getOnboardingFunnel:            async ()       => (await api.get('/admin/analytics/funnel')).data,
    getRetentionCohorts:            async ()       => (await api.get('/admin/analytics/retention')).data,
    getRoutineHeatmap:              async (w = 90) => (await api.get('/admin/analytics/routine-heatmap',            { params: { window_days: w } })).data,
    getCategoryEffectiveness:       async (w = 90) => (await api.get('/admin/analytics/category-effectiveness',     { params: { window_days: w } })).data,
};
