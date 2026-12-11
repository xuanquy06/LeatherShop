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

/* Hero Campaign Carousel with hover-pause & keyboard support */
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

    var activePill = document.querySelector(".variant-pill.active");
    if (activePill) {
        selectVariantPill(activePill);
    }
});
