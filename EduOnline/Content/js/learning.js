/* File: Content/js/learning.js - trình phát video, accordion bài học và lưu tiến độ học tập
   Cấu hình do server ghi vào window.EDU_LEARN (xem Student/Learning.aspx.cs). */
(function () {
    // ---------- Đồng bộ phần trăm tiến độ & Accordion danh sách bài học ----------
    function syncProgressLabel() {
        var bar = document.getElementById('progressBar');
        var label = document.getElementById('progressPercentLabel');
        if (bar && label) {
            var text = (bar.textContent || '').trim();
            if (text) label.textContent = text;
        }
    }

    function updateCurriculumCounts() {
        var sections = document.querySelectorAll('[data-section-item="true"]');
        var grandDone = 0;
        var grandTotal = 0;

        sections.forEach(function (sec) {
            var links = sec.querySelectorAll('.stu-lesson-link');
            var total = links.length;
            var done = sec.querySelectorAll('.stu-lesson-link.is-completed').length;
            grandDone += done;
            grandTotal += total;

            var badge = sec.querySelector('[data-section-count="true"]');
            if (badge) {
                badge.textContent = done + '/' + total;
            }
        });

        var totalBadge = document.getElementById('totalLessonsDoneBadge');
        if (totalBadge) {
            if (grandTotal > 0) {
                totalBadge.textContent = grandDone + '/' + grandTotal + ' bài';
                totalBadge.style.display = '';
            } else {
                totalBadge.style.display = 'none';
            }
        }
    }

    function initAccordion() {
        var triggers = document.querySelectorAll('[data-accordion-trigger="true"]');
        if (!triggers.length) return;

        var activeExpanded = false;

        triggers.forEach(function (btn) {
            var targetId = btn.getAttribute('data-target');
            var body = targetId ? document.getElementById(targetId) : null;
            if (!body) return;

            btn.addEventListener('click', function () {
                var isOpen = btn.getAttribute('aria-expanded') === 'true';
                btn.setAttribute('aria-expanded', isOpen ? 'false' : 'true');
                body.classList.toggle('is-open', !isOpen);
            });

            if (body.querySelector('.stu-lesson-link.is-active')) {
                btn.setAttribute('aria-expanded', 'true');
                body.classList.add('is-open');
                activeExpanded = true;
            }
        });

        // Nếu không tìm thấy bài đang học, mở chương đầu tiên mặc định
        if (!activeExpanded) {
            var firstBtn = triggers[0];
            var firstTarget = firstBtn.getAttribute('data-target');
            var firstBody = firstTarget ? document.getElementById(firstTarget) : null;
            if (firstBody) {
                firstBtn.setAttribute('aria-expanded', 'true');
                firstBody.classList.add('is-open');
            }
        }

        // Cuộn nhẹ tới bài học đang mở trong sidebar
        var activeLink = document.querySelector('.stu-curriculum-scroll .stu-lesson-link.is-active');
        var scrollBox = document.querySelector('.stu-curriculum-scroll');
        if (activeLink && scrollBox) {
            var linkTop = activeLink.offsetTop;
            var boxHeight = scrollBox.clientHeight;
            if (linkTop > boxHeight / 2) {
                scrollBox.scrollTop = linkTop - boxHeight / 3;
            }
        }
    }

    syncProgressLabel();
    updateCurriculumCounts();
    initAccordion();

    // ---------- Trình phát video và lưu tiến độ ----------
    var cfg = window.EDU_LEARN;
    if (!cfg) return;

    var statusEl = document.getElementById('saveStatus');
    var SAVE_INTERVAL_MS = 10000;

    function setStatus(text, state) {
        if (!statusEl) return;
        statusEl.textContent = text;
        statusEl.classList.remove('is-saved', 'is-error', 'is-done');
        if (state) statusEl.classList.add(state);
    }

    // Gửi yêu cầu lưu tiến độ tới Student/ProgressHandler.ashx (kèm token chống CSRF)
    function send(action, position) {
        var body = 'action=' + encodeURIComponent(action) +
                   '&lessonId=' + encodeURIComponent(cfg.lessonId) +
                   '&position=' + encodeURIComponent(Math.floor(position));
        return fetch(cfg.handler, {
            method: 'POST',
            credentials: 'same-origin',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
                'X-Edu-Token': cfg.token
            },
            body: body
        }).then(function (r) { return r.json(); }).catch(function () { return null; });
    }

    function savePosition(pos) {
        if (!(pos >= 0)) return;
        send('position', pos).then(function (res) {
            if (res && res.ok) {
                setStatus('Đã lưu vị trí xem', 'is-saved');
            } else {
                setStatus('Chưa lưu được tiến độ', 'is-error');
            }
        });
    }

    // Cập nhật giao diện sau khi bài học được đánh dấu hoàn thành
    function onCompleted() {
        send('complete', 0).then(function (res) {
            if (!res || !res.ok) {
                setStatus('Chưa lưu được tiến độ', 'is-error');
                return;
            }
            var bar = document.getElementById('progressBar');
            if (bar) {
                bar.style.width = res.percent + '%';
                bar.textContent = res.percent + '%';
            }
            syncProgressLabel();

            var check = document.getElementById('lesson-check-' + cfg.lessonId);
            if (check) {
                check.textContent = '✔';
                var parentLink = check.closest('.stu-lesson-link');
                if (parentLink) parentLink.classList.add('is-completed');
            }
            updateCurriculumCounts();

            setStatus('Đã hoàn thành bài học', 'is-done');
            var doneBtn = document.getElementById('btnDoneClient');
            if (doneBtn) doneBtn.style.display = 'none';
        });
    }

    // ---------- YouTube (IFrame Player API) ----------
    if (cfg.kind === 'youtube') {
        var player = null;
        window.onYouTubeIframeAPIReady = function () {
            player = new YT.Player('player', {
                videoId: cfg.videoId,
                playerVars: { start: cfg.start || 0, rel: 0, modestbranding: 1 },
                events: {
                    onStateChange: function (e) {
                        if (e.data === YT.PlayerState.ENDED) onCompleted();
                        if (e.data === YT.PlayerState.PAUSED) savePosition(player.getCurrentTime());
                    }
                }
            });
        };
        var tag = document.createElement('script');
        tag.src = 'https://www.youtube.com/iframe_api';
        document.head.appendChild(tag);

        setInterval(function () {
            if (player && player.getPlayerState && player.getPlayerState() === 1) {
                savePosition(player.getCurrentTime());
            }
        }, SAVE_INTERVAL_MS);
    }

    // ---------- Tệp video (.mp4 / .webm / .ogg) ----------
    else if (cfg.kind === 'file') {
        var video = document.getElementById('html5video');
        if (video) {
            video.addEventListener('loadedmetadata', function () {
                if (cfg.start > 0 && cfg.start < video.duration - 3) video.currentTime = cfg.start;
            });
            video.addEventListener('pause', function () { savePosition(video.currentTime); });
            video.addEventListener('ended', onCompleted);
            setInterval(function () {
                if (!video.paused && !video.ended) savePosition(video.currentTime);
            }, SAVE_INTERVAL_MS);
        }
    }
    // Vimeo: chỉ nhúng, học viên bấm "Đánh dấu hoàn thành" thủ công.
})();
