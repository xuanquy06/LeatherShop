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
        btn.form.submit();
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
            info.textContent = "Phiên bản này hiện tạm hết hàng — vui lòng chọn màu/size khác";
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
        }, 6500);
    }
}

/* Subtle Gentle Holiday Snowfall inside Hero Banner */
function initHeroSnow() {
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
        requestAnimationFrame(draw);
    }
    requestAnimationFrame(draw);
}

document.addEventListener("DOMContentLoaded", function () {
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
    }
    resetHeroAutoPlay();
    initHeroSnow();

    var activePill = document.querySelector(".variant-pill.active");
    if (activePill) {
        selectVariantPill(activePill);
    }

    document.addEventListener("click", function (e) {
        var userMenu = document.getElementById("userMenu");
        if (userMenu && !userMenu.contains(e.target)) {
            closeUserMenu();
        }
        var catMenu = document.getElementById("catMenu");
        if (catMenu && !catMenu.contains(e.target)) {
            closeCatMenu();
        }
    });

    document.addEventListener("keydown", function (e) {
        if (e.key === "Escape") {
            closeUserMenu();
            closeCatMenu();
        }
    });
});
