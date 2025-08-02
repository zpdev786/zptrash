window.addEventListener('message', function(event) {
    if (event.data.action === 'show') {
        const notif = document.getElementById('notif');
        notif.style.display = 'block';
        setTimeout(() => notif.style.display = 'none', 3000);
    }
});
