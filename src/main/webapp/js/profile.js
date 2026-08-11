/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */

document.addEventListener("DOMContentLoaded", function() {
    const profileBtn = document.getElementById("profileBtn");
    const profileModal = document.getElementById("profileModal");
    const closeBtn = document.getElementById("closeProfile");

    if (profileBtn) {
        profileBtn.addEventListener("click", function(e) {
            e.preventDefault();
            profileModal.style.display = "flex";
        });
    }

    if (closeBtn) {
        closeBtn.addEventListener("click", function() {
            profileModal.style.display = "none";
        });
    }

    window.addEventListener("click", function(e) {
        if (e.target === profileModal) {
            profileModal.style.display = "none";
        }
    });
});
