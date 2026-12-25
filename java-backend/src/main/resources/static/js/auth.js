(() => {
    const rolePages = {
        student: 'student_dashboard.html',
        faculty: 'faculty_dashboard.html',
        hod: 'faculty_dashboard.html',
        admin: 'admin_panel.html',
        principal: 'principal_dashboard.html'
    };

    const originalFetch = window.fetch.bind(window);
    window.fetch = (input, init = {}) => {
        const url = typeof input === 'string' ? input : input.url;
        const rewritten = url.replace(/^http:\/\/localhost:5000/, '');
        const options = { ...init, credentials: init.credentials || 'include' };
        return typeof input === 'string'
            ? originalFetch(rewritten, options)
            : originalFetch(input, options);
    };

    async function guardDashboard() {
        const currentPage = window.location.pathname.split('/').pop();
        try {
            const response = await originalFetch('/api/auth/me', { credentials: 'include' });
            if (!response.ok) throw new Error('Authentication required');
            const user = await response.json();
            const expected = rolePages[String(user.role).toLowerCase()];

            sessionStorage.setItem('userRole', user.role);
            sessionStorage.setItem('userId', String(user.ref_id || ''));

            if (expected && currentPage !== expected) {
                window.location.replace(`../pages/${expected}`);
            }
        } catch (_) {
            window.location.replace('../index.html');
        }
    }

    document.querySelectorAll('.logout-link').forEach(link => {
        link.addEventListener('click', async event => {
            event.preventDefault();
            try {
                await originalFetch('/api/auth/logout', {
                    method: 'POST',
                    credentials: 'include'
                });
            } finally {
                sessionStorage.clear();
                window.location.replace('../index.html');
            }
        });
    });

    if (!window.location.pathname.endsWith('/index.html') && !window.location.pathname.endsWith('/')) {
        guardDashboard();
    }
})();
