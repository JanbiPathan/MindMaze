// Navigate to games catalog
function openGame(gameName) {
    window.location.href = `game?highlight=${encodeURIComponent(gameName)}`;
}

// Auto scroll
const container = document.querySelector('.games-container');
if (container) {
    setInterval(() => {
        container.scrollBy({ left: 2, behavior: 'smooth' });
        if (container.scrollLeft + container.clientWidth >= container.scrollWidth) {
            container.scrollTo({ left: 0, behavior: 'smooth' });
        }
    }, 30);
}
