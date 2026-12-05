const navigation = document.querySelector('.nav-con-menu');
const toggle = navigation.querySelector('.nav-menu-toggle');
const links = document.getElementById(toggle.getAttribute('aria-controls'));

function setMenuOpen(open) {
    links.hidden = !open;
    toggle.setAttribute('aria-expanded', String(open));
}

setMenuOpen(false);
toggle.after(links);
toggle.hidden = false;

toggle.addEventListener('click', () => setMenuOpen(links.hidden));

document.addEventListener('click', (event) => {
    if (!toggle.contains(event.target) && !links.contains(event.target)) {
        setMenuOpen(false);
    }
});

document.addEventListener('keydown', (event) => {
    if (event.key === 'Escape' && !links.hidden) {
        setMenuOpen(false);
        toggle.focus();
    }
});

for (const link of links.querySelectorAll('a')) {
    if (link.pathname === window.location.pathname) {
        link.setAttribute('aria-current', 'page');
    }
}