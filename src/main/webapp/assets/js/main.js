function toggleMobileNav() {
    var nav = document.getElementById("mobileMenu");
    var btn = document.getElementById("navToggleBtn");
    if (nav) {
        var isOpen = nav.classList.toggle("open");
        if (btn) {
            btn.setAttribute("aria-expanded", isOpen ? "true" : "false");
        }
    }
}

function toggleUserMenu(event) {
    if (event) {
        event.stopPropagation();
    }
    closeCatMenu();
    var menu = document.getElementById("userMenu");
    var btn = document.getElementById("userMenuBtn");
    if (menu) {
        var isOpen = menu.classList.toggle("open");
        if (btn) {
            btn.setAttribute("aria-expanded", isOpen ? "true" : "false");
        }
    }
}

function closeUserMenu() {
    var menu = document.getElementById("userMenu");
    var btn = document.getElementById("userMenuBtn");
    if (menu && menu.classList.contains("open")) {
        menu.classList.remove("open");
        if (btn) {
            btn.setAttribute("aria-expanded", "false");
        }
    }
}

function toggleCatMenu(event) {
    if (event) {
        event.stopPropagation();
    }
    closeUserMenu();
    var menu = document.getElementById("catMenu");
    var btn = document.getElementById("catMenuBtn");
    if (menu) {
        var isOpen = menu.classList.toggle("open");
        if (btn) {
            btn.setAttribute("aria-expanded", isOpen ? "true" : "false");
        }
    }
}

function closeCatMenu() {
    var menu = document.getElementById("catMenu");
    var btn = document.getElementById("catMenuBtn");
    if (menu && menu.classList.contains("open")) {
        menu.classList.remove("open");
        if (btn) {
            btn.setAttribute("aria-expanded", "false");
        }
    }
}

function stepQty(inputId, delta) {
    var input = document.getElementById(inputId);
    if (!input || input.disabled) return;
    var min = parseInt(input.min || "1", 10);
    var max = parseInt(input.max || "99", 10);
    var current = parseInt(input.value || "1", 10);
    var next = Math.max(min, Math.min(max, current + delta));
    input.value = next;
}

function stepCartQty(btn, delta) {
    if (!btn || !btn.form) return;
    var input = btn.form.querySelector('input[name="quantity"]');
    if (!input) return;
    var min = parseInt(input.min || "1", 10);
    var max = parseInt(input.max || "99", 10);
    var current = parseInt(input.value || "1", 10);
    var next = Math.max(min, Math.min(max, current + delta));
    if (next !== current) {
        input.value = next;
        submitPartialForm(btn.form);
    }
}

function selectVariantPill(btn) {
    if (!btn) return;
    var pills = document.querySelectorAll(".variant-pill");
    for (var i = 0; i < pills.length; i++) {
        pills[i].classList.remove("active");
        pills[i].setAttribute("aria-pressed", "false");
    }
    btn.classList.add("active");
    btn.setAttribute("aria-pressed", "true");

    var variantInput = document.getElementById("variantIdInput");
    var qtyInput = document.getElementById("qtyInput");
    var addBtn = document.getElementById("addBtn");
    var info = document.getElementById("stockInfo");

    var variantId = btn.getAttribute("data-id");
    var stock = parseInt(btn.getAttribute("data-stock") || "0", 10);

    if (variantInput) {
        variantInput.value = variantId;
    }

    if (stock > 0) {
        if (info) {
            info.textContent = "Sẵn sàng giao hàng: còn " + stock + " sản phẩm trong kho";
            info.className = "stock-info";
        }
        if (qtyInput) {
            qtyInput.disabled = false;
            qtyInput.max = stock;
            if (parseInt(qtyInput.value || "1", 10) > stock) {
                qtyInput.value = stock;
            }
        }
        if (addBtn) {
            addBtn.disabled = false;
        }
    } else {
        if (info) {
            info.textContent = "Phiên bản này hiện tạm hết hàng - vui lòng chọn màu/size khác";
            info.className = "stock-info out";
        }
        if (qtyInput) {
            qtyInput.disabled = true;
        }
        if (addBtn) {
            addBtn.disabled = true;
        }
    }
}

function dismissAlert(btn) {
    if (btn && btn.parentElement) {
        btn.parentElement.style.display = "none";
    }
}

function fillVariantForm(btn) {
    if (!btn) return;
    var colorInput = document.getElementById("variantColorInput");
    var sizeInput = document.getElementById("variantSizeInput");
    var stockInput = document.getElementById("variantStockInput");
    if (colorInput) colorInput.value = btn.getAttribute("data-color") || "";
    if (sizeInput) sizeInput.value = btn.getAttribute("data-size") || "";
    if (stockInput) {
        stockInput.value = btn.getAttribute("data-stock") || "0";
        stockInput.focus();
    }
}

/* Hero Campaign Carousel */
var heroIndex = 0;
var heroTimer = null;
var heroPaused = false;

function showHeroSlide(index) {
    var slides = document.querySelectorAll(".hero-slide");
    var dots = document.querySelectorAll(".hero-dot");
    if (!slides.length) return;
    heroIndex = (index + slides.length) % slides.length;
    for (var i = 0; i < slides.length; i++) {
        slides[i].classList.toggle("active", i === heroIndex);
    }
    for (var j = 0; j < dots.length; j++) {
        dots[j].classList.toggle("active", j === heroIndex);
        dots[j].setAttribute("aria-selected", j === heroIndex ? "true" : "false");
    }
}

function moveHeroSlide(delta) {
    showHeroSlide(heroIndex + delta);
    resetHeroAutoPlay();
}

function goHeroSlide(index) {
    showHeroSlide(index);
    resetHeroAutoPlay();
}

function resetHeroAutoPlay() {
    if (heroTimer) {
        clearInterval(heroTimer);
    }
    var slides = document.querySelectorAll(".hero-slide");
    if (slides.length > 1 && !window.matchMedia("(prefers-reduced-motion: reduce)").matches) {
        heroTimer = setInterval(function () {
            if (!heroPaused) {
                showHeroSlide(heroIndex + 1);
            }
        }, 10000);
    }
}

/* Subtle Gentle Holiday Snowfall inside Hero Banner */
var heroSnowRafId = null;
var heroSnowResizeFn = null;

function stopHeroSnow() {
    if (heroSnowRafId) {
        cancelAnimationFrame(heroSnowRafId);
        heroSnowRafId = null;
    }
    if (heroSnowResizeFn) {
        window.removeEventListener("resize", heroSnowResizeFn);
        heroSnowResizeFn = null;
    }
}

function initHeroSnow() {
    stopHeroSnow();
    var canvas = document.getElementById("heroSnowCanvas");
    if (!canvas || window.matchMedia("(prefers-reduced-motion: reduce)").matches) return;
    var ctx = canvas.getContext("2d");
    if (!ctx) return;

    var flakes = [];
    var count = 38;

    function resize() {
        canvas.width = canvas.offsetWidth || window.innerWidth;
        canvas.height = canvas.offsetHeight || 460;
    }
    resize();
    heroSnowResizeFn = resize;
    window.addEventListener("resize", resize);

    for (var i = 0; i < count; i++) {
        flakes.push({
            x: Math.random() * canvas.width,
            y: Math.random() * canvas.height,
            r: Math.random() * 2.1 + 0.8,
            vy: Math.random() * 0.55 + 0.25,
            vx: (Math.random() - 0.5) * 0.35,
            a: Math.random() * 0.45 + 0.2
        });
    }

    function draw() {
        if (!document.body.contains(canvas)) {
            stopHeroSnow();
            return;
        }
        ctx.clearRect(0, 0, canvas.width, canvas.height);
        for (var i = 0; i < flakes.length; i++) {
            var f = flakes[i];
            ctx.beginPath();
            ctx.arc(f.x, f.y, f.r, 0, Math.PI * 2);
            ctx.fillStyle = "rgba(255, 250, 240, " + f.a + ")";
            ctx.fill();
            f.y += f.vy;
            f.x += f.vx;
            if (f.y > canvas.height) {
                f.y = -4;
                f.x = Math.random() * canvas.width;
            }
            if (f.x > canvas.width) f.x = 0;
            if (f.x < 0) f.x = canvas.width;
        }
        heroSnowRafId = requestAnimationFrame(draw);
    }
    heroSnowRafId = requestAnimationFrame(draw);
}

/* ==========================================================================
   PARTIAL-PAGE NAVIGATION & AJAX FORM UPDATES (NO FULL-PAGE RELOAD)
   ========================================================================== */
var pjaxController = null;
var pjaxBar = null;

function setPjaxLoading(loading) {
    if (!pjaxBar) {
        pjaxBar = document.createElement("div");
        pjaxBar.className = "pjax-progress";
        pjaxBar.setAttribute("aria-hidden", "true");
        document.body.appendChild(pjaxBar);
    }
    pjaxBar.classList.toggle("is-loading", !!loading);
}

function initPageWidgets() {
    if (heroTimer) {
        clearInterval(heroTimer);
        heroTimer = null;
    }
    heroIndex = 0;
    heroPaused = false;

    var carousel = document.querySelector(".hero-carousel");
    if (carousel) {
        carousel.addEventListener("mouseenter", function () { heroPaused = true; });
        carousel.addEventListener("mouseleave", function () { heroPaused = false; });
        carousel.addEventListener("focusin", function () { heroPaused = true; });
        carousel.addEventListener("focusout", function () { heroPaused = false; });
        carousel.addEventListener("keydown", function (e) {
            if (e.key === "ArrowLeft") moveHeroSlide(-1);
            if (e.key === "ArrowRight") moveHeroSlide(1);
        });
        resetHeroAutoPlay();
        initHeroSnow();
    } else {
        stopHeroSnow();
    }

    var activePill = document.querySelector(".variant-pill.active");
    if (activePill) {
        selectVariantPill(activePill);
    }
}

function applyPartialHtml(htmlText, finalUrl, options) {
    var parser = new DOMParser();
    var doc = parser.parseFromString(htmlText, "text/html");
    var nextMain = doc.getElementById("mainContent");
    var curMain = document.getElementById("mainContent");
    if (!nextMain || !curMain) {
        window.location.href = finalUrl;
        return;
    }

    var prevPath = window.location.pathname;
    var nextUrlObj = new URL(finalUrl, window.location.origin);
    var samePath = prevPath === nextUrlObj.pathname;
    var savedScrollY = window.scrollY;

    if (doc.title) {
        document.title = doc.title;
    }

    // Keep stylesheet synced if server updated CSS cache-buster version
    var nextCss = doc.querySelector('link[rel="stylesheet"][href*="style.css"]');
    var curCss = document.querySelector('link[rel="stylesheet"][href*="style.css"]');
    if (nextCss && curCss && nextCss.getAttribute("href") !== curCss.getAttribute("href")) {
        curCss.setAttribute("href", nextCss.getAttribute("href"));
    }

    // Update header state (active tab, cart badge, checkout header visibility) without full reload
    var nextHeader = doc.querySelector(".site-header");
    var curHeader = document.querySelector(".site-header");
    if (nextHeader && curHeader) {
        curHeader.innerHTML = nextHeader.innerHTML;
    }

    // Replace only <main id="mainContent">
    curMain.className = nextMain.className;
    curMain.innerHTML = nextMain.innerHTML;

    if (!options || options.pushState !== false) {
        if (window.location.href !== nextUrlObj.href) {
            history.pushState({ pjax: true }, "", nextUrlObj.href);
        }
    }

    closeUserMenu();
    closeCatMenu();
    initPageWidgets();

    if (options && options.preserveScroll) {
        window.scrollTo(0, savedScrollY);
    } else if (nextUrlObj.hash) {
        var targetEl = document.querySelector(nextUrlObj.hash);
        if (targetEl) targetEl.scrollIntoView();
    } else if (samePath && options && options.keepScrollOnSamePath) {
        window.scrollTo(0, savedScrollY);
    } else {
        window.scrollTo(0, 0);
    }
}

function fetchPartial(url, fetchOpts, swapOpts) {
    if (pjaxController && typeof pjaxController.abort === "function") {
        pjaxController.abort();
    }
    var opts = Object.assign({ credentials: "same-origin" }, fetchOpts || {});
    if (typeof AbortController !== "undefined") {
        pjaxController = new AbortController();
        opts.signal = pjaxController.signal;
    }

    setPjaxLoading(true);
    fetch(url, opts)
        .then(function (res) {
            var ct = res.headers.get("content-type") || "";
            if (!res.ok || ct.indexOf("text/html") === -1) {
                window.location.href = res.url || url;
                return null;
            }
            return res.text().then(function (text) {
                return { text: text, finalUrl: res.url || url };
            });
        })
        .then(function (payload) {
            setPjaxLoading(false);
            if (!payload) return;
            applyPartialHtml(payload.text, payload.finalUrl, swapOpts);
        })
        .catch(function (err) {
            setPjaxLoading(false);
            if (err && err.name === "AbortError") return;
            window.location.href = url;
        });
}

function submitPartialForm(form) {
    if (!form) return;
    var method = (form.getAttribute("method") || "get").toLowerCase();
    var action = form.getAttribute("action") || window.location.href;
    var formData = new FormData(form);
    var params = new URLSearchParams();
    formData.forEach(function (val, key) {
        if (typeof val === "string") {
            params.append(key, val);
        }
    });

    if (method === "get") {
        var urlObj = new URL(action, window.location.origin);
        urlObj.search = params.toString();
        fetchPartial(urlObj.href, { method: "GET" }, { keepScrollOnSamePath: true });
    } else {
        fetchPartial(
            action,
            {
                method: "POST",
                headers: { "Content-Type": "application/x-www-form-urlencoded; charset=UTF-8" },
                body: params.toString()
            },
            { keepScrollOnSamePath: true }
        );
    }
}

function shouldInterceptLink(link, e) {
    if (!link || !link.href) return false;
    if (e.defaultPrevented || e.button !== 0 || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return false;
    if (link.target && link.target !== "_self") return false;
    if (link.hasAttribute("download") || link.hasAttribute("data-no-pjax")) return false;

    var rawHref = link.getAttribute("href") || "";
    if (!rawHref || rawHref.charAt(0) === "#" || rawHref.indexOf("javascript:") === 0) return false;

    var urlObj;
    try {
        urlObj = new URL(link.href, window.location.origin);
    } catch (err) {
        return false;
    }
    if (urlObj.origin !== window.location.origin) return false;
    if (urlObj.pathname.indexOf("/logout") !== -1) return false;
    return true;
}

function shouldInterceptForm(form, e) {
    if (!form || e.defaultPrevented || form.hasAttribute("data-no-pjax")) return false;
    if (form.enctype && form.enctype.indexOf("multipart") !== -1) return false;
    var method = (form.getAttribute("method") || "get").toLowerCase();
    if (method === "get") return true;

    var action = form.getAttribute("action") || "";
    if (action.indexOf("/cart") !== -1 || action.indexOf("/admin/products") !== -1 || action.indexOf("/admin/orders") !== -1) {
        return true;
    }
    return false;
}

document.addEventListener("DOMContentLoaded", function () {
    initPageWidgets();

    document.addEventListener("click", function (e) {
        var userMenu = document.getElementById("userMenu");
        if (userMenu && !userMenu.contains(e.target)) {
            closeUserMenu();
        }
        var catMenu = document.getElementById("catMenu");
        if (catMenu && !catMenu.contains(e.target)) {
            closeCatMenu();
        }

        var link = e.target.closest ? e.target.closest("a[href]") : null;
        if (shouldInterceptLink(link, e)) {
            e.preventDefault();
            var keepScroll = link.closest(".sidebar-cat-list") !== null;
            fetchPartial(link.href, { method: "GET" }, { keepScrollOnSamePath: keepScroll });
        }
    });

    document.addEventListener("submit", function (e) {
        var form = e.target;
        if (shouldInterceptForm(form, e)) {
            e.preventDefault();
            submitPartialForm(form);
        }
    });

    window.addEventListener("popstate", function () {
        fetchPartial(window.location.href, { method: "GET" }, { pushState: false });
    });

    document.addEventListener("keydown", function (e) {
        if (e.key === "Escape") {
            closeUserMenu();
            closeCatMenu();
        }
    });
});
