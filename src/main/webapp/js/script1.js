/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */

// Auto-scroll the featured games section slowly
function openGame(gameName) {
    window.location.href = `games.jsp?game=${gameName}`;
}

// Auto scroll
const container = document.querySelector('.games-container');
let scrollInterval;
if (container) {
    scrollInterval = setInterval(() => {
        container.scrollBy({ left: 2, behavior: 'smooth' });
        if (container.scrollLeft + container.clientWidth >= container.scrollWidth) {
            container.scrollTo({ left: 0, behavior: 'smooth' });
        }
    }, 30);
}
