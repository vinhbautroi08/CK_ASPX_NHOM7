/* File: Content/js/dashboard.js
   - Biểu đồ Chart.js từ window.EDU_CHARTS (tương thích Admin, Instructor & Student Dashboard)
   - Điều khiển sidebar mobile, active nav link, breadcrumb & avatar viết tắt
*/
(function () {
    'use strict';

    /* ----- 1. Dashboard Shell UI Helpers (Admin / Instructor) ----- */
    function initDashboardUI() {
        if (window.__EDU_DASH_UI_READY__) return;
        window.__EDU_DASH_UI_READY__ = true;

        var body = document.body;
        var toggleBtn = document.getElementById('dashMenuToggle');
        var closeBtn = document.getElementById('dashSidebarClose');
        var backdrop = document.getElementById('dashBackdrop');

        function setSidebar(open) {
            body.classList.toggle('dash-sidebar-open', open);
        }

        if (toggleBtn) {
            toggleBtn.addEventListener('click', function () {
                setSidebar(!body.classList.contains('dash-sidebar-open'));
            });
        }
        if (closeBtn) {
            closeBtn.addEventListener('click', function () { setSidebar(false); });
        }
        if (backdrop) {
            backdrop.addEventListener('click', function () { setSidebar(false); });
        }
        document.addEventListener('keydown', function (e) {
            if (e.key === 'Escape' && body.classList.contains('dash-sidebar-open')) {
                setSidebar(false);
            }
        });

        // Highlight active sidebar link based on current route
        var path = (window.location.pathname || '').toLowerCase();
        var navLinks = document.querySelectorAll('.dash-nav .dash-nav-link');
        var activeMatched = false;

        // Child course-management routes map back to "MyCourses"
        var courseSubRoutes = [
            '/instructor/managesections.aspx',
            '/instructor/managelessons.aspx',
            '/instructor/manageassignments.aspx',
            '/instructor/managequizzes.aspx',
            '/instructor/quizquestions.aspx',
            '/instructor/quizresults.aspx',
            '/instructor/gradesubmissions.aspx'
        ];
        var isCourseSubRoute = courseSubRoutes.some(function (r) {
            return path.indexOf(r) !== -1;
        });

        navLinks.forEach(function (link) {
            var href = (link.getAttribute('href') || '').split('?')[0].toLowerCase();
            if (!href || href === '#') return;
            if (path.endsWith(href) || (href !== '/' && path.indexOf(href) !== -1)) {
                link.classList.add('active');
                activeMatched = true;
            }
        });

        if (!activeMatched && isCourseSubRoute) {
            navLinks.forEach(function (link) {
                var href = (link.getAttribute('href') || '').toLowerCase();
                if (href.indexOf('/instructor/mycourses.aspx') !== -1) {
                    link.classList.add('active');
                }
            });
        }

        // Dynamic breadcrumb current label from page H1 or document.title
        var crumbCurrent = document.getElementById('dashCrumbCurrent');
        if (crumbCurrent) {
            var h1 = document.querySelector('.dash-main h1');
            if (h1 && h1.textContent.trim()) {
                var text = h1.textContent.trim();
                crumbCurrent.textContent = text.length > 48 ? text.slice(0, 48) + '…' : text;
            } else if (document.title) {
                crumbCurrent.textContent = document.title.split(' - ')[0].trim();
            }
        }

        // Generate user initials inside avatar badges from lblUser
        var nameLabel = document.querySelector('.dash-user-name');
        var fullName = nameLabel ? (nameLabel.textContent || '').trim() : '';
        if (fullName) {
            var parts = fullName.split(/\s+/).filter(Boolean);
            var initials = parts.length >= 2
                ? (parts[0][0] + parts[parts.length - 1][0])
                : parts[0].slice(0, 2);
            initials = initials.toUpperCase();

            document.querySelectorAll('.dash-avatar-auto').forEach(function (el) {
                el.textContent = initials;
            });
        }
    }

    /* ----- 2. Chart.js Renderer (backward-compatible with EDU_CHARTS) ----- */
    function initCharts() {
        var charts = window.EDU_CHARTS || [];
        if (!window.Chart || !charts.length) return;

        // Clean Vietnamese typography on Chart.js
        Chart.defaults.font.family = '"Be Vietnam Pro", system-ui, -apple-system, "Segoe UI", sans-serif';
        Chart.defaults.color = '#64748B';

        var palette = [
            '#4F46E5', // Indigo
            '#10B981', // Emerald / Mint
            '#F59E0B', // Amber
            '#0EA5E9', // Sky
            '#8B5CF6', // Violet
            '#EC4899', // Pink
            '#14B8A6', // Teal
            '#EF4444'  // Rose
        ];

        var softFill = [
            'rgba(79, 70, 229, 0.12)',
            'rgba(16, 185, 129, 0.12)',
            'rgba(245, 158, 11, 0.12)',
            'rgba(14, 165, 233, 0.12)'
        ];

        charts.forEach(function (c) {
            var canvas = document.getElementById(c.Id);
            if (!canvas) return;

            // Prevent duplicate initialization if script is loaded by both Master and Page
            if (typeof Chart.getChart === 'function' && Chart.getChart(canvas)) {
                return;
            }

            var isPie = c.Type === 'doughnut';
            var isLine = c.Type === 'line';
            var isBar = c.Type === 'bar';

            var datasets = c.Datasets.map(function (d, i) {
                var color = palette[i % palette.length];
                return {
                    label: d.Label,
                    data: d.Data,
                    backgroundColor: isPie ? palette : (isLine ? softFill[i % softFill.length] : color),
                    borderColor: isPie ? '#ffffff' : color,
                    borderWidth: isLine ? 2.5 : (isPie ? 3 : 0),
                    tension: 0.35,
                    fill: isLine,
                    pointRadius: isLine ? 4 : 0,
                    pointHoverRadius: isLine ? 6 : 0,
                    pointBackgroundColor: '#ffffff',
                    pointBorderColor: color,
                    pointBorderWidth: 2,
                    borderRadius: isBar ? 8 : 0,
                    maxBarThickness: 44
                };
            });

            var options = {
                responsive: true,
                maintainAspectRatio: false,
                interaction: { mode: 'index', intersect: false },
                plugins: {
                    legend: {
                        display: isPie || datasets.length > 1,
                        position: 'bottom',
                        labels: {
                            usePointStyle: true,
                            pointStyle: 'circle',
                            padding: 18,
                            boxWidth: 8,
                            font: { size: 12, weight: '500' }
                        }
                    },
                    tooltip: {
                        backgroundColor: '#0F172A',
                        titleColor: '#F8FAFC',
                        bodyColor: '#E2E8F0',
                        padding: 12,
                        cornerRadius: 10,
                        displayColors: true,
                        boxPadding: 5
                    }
                }
            };

            if (isPie) {
                options.cutout = '66%';
                options.interaction = { mode: 'nearest', intersect: true };
            } else {
                var gridStyle = { color: '#F1F5F9', drawTicks: false };
                var valueAxis = {
                    beginAtZero: true,
                    ticks: { precision: 0, padding: 8 },
                    grid: gridStyle,
                    border: { display: false }
                };
                var catAxis = {
                    ticks: { padding: 8 },
                    grid: { display: false },
                    border: { display: false }
                };
                if (c.Percent) valueAxis.max = 100;
                if (c.Horizontal) {
                    options.indexAxis = 'y';
                    options.scales = { x: valueAxis, y: catAxis };
                } else {
                    options.scales = { x: catAxis, y: valueAxis };
                }
            }

            new Chart(canvas, {
                type: c.Type,
                data: { labels: c.Labels, datasets: datasets },
                options: options
            });
        });
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', function () {
            initDashboardUI();
            initCharts();
        });
    } else {
        initDashboardUI();
        initCharts();
    }
})();
