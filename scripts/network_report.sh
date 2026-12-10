#!/usr/bin/env bash
set -u

print_section() {
    echo "=========================================="
    echo " $1"
    echo "=========================================="
}

echo "Network Report — $(date '+%Y-%m-%d %H:%M:%S')"
echo ""

print_section "1. IP-адреси (ip -br a)"
ip -br a
echo ""

print_section "2. Маршрут за замовчуванням (ip route | grep default)"
ip route | grep default || echo "Маршрут за замовчуванням не знайдено"
echo ""

print_section "3. Порти, що слухають (ss -tlnp)"
ss -tlnp
echo ""

print_section "4. Статус фаєрвола"
if command -v ufw >/dev/null 2>&1; then
    # Використовуємо -n (non-interactive), щоб sudo не зависав у очікуванні пароля
    if sudo -n ufw status >/dev/null 2>&1; then
        sudo -n ufw status
    else
        echo "UFW service state: $(systemctl is-active ufw 2>/dev/null || echo 'unknown')"
        echo "(Для детального 'sudo ufw status' потрібні права sudo без запиту пароля)"
    fi
else
    echo "ufw не встановлено. Статус служби: $(systemctl is-active ufw 2>/dev/null || echo 'inactive')"
fi
echo ""

print_section "5. Перевірка доступності інтернету (ping -c 1 8.8.8.8)"
if ping -c 1 -W 2 8.8.8.8 >/dev/null 2>&1; then
    echo "Статус: Інтернет доступний (8.8.8.8 відповідає)"
else
    echo "Статус: Інтернет недоступний (8.8.8.8 не відповідає)"
fi
