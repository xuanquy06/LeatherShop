function toggleMobileNav() {
    var nav = document.getElementById("mainNavLinks");
    if (nav) {
        nav.classList.toggle("open");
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

function selectVariantPill(btn) {
    if (!btn) return;
    var pills = document.querySelectorAll(".variant-pill");
    for (var i = 0; i < pills.length; i++) {
        pills[i].classList.remove("active");
    }
    btn.classList.add("active");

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
            info.textContent = "Sẵn sàng giao: còn " + stock + " sản phẩm trong kho";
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
