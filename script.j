// Mobil menyu idarəetməsi
const mobileMenu = document.getElementById('mobileMenu');
const navLinks = document.getElementById('navLinks');

mobileMenu.addEventListener('click', () => {
    navLinks.classList.toggle('active');
});

// Menyudan link seçildikdə mobil menyunu bağla
document.querySelectorAll('.nav-links a').forEach(link => {
    link.addEventListener('click', () => {
        navLinks.classList.remove('active');
    });
});

// Əlaqə forması göndərilmə simulyasiyası
const contactForm = document.getElementById('contactForm');
const formStatus = document.getElementById('formStatus');

contactForm.addEventListener('submit', function(e) {
    e.preventDefault();
    
    const name = document.getElementById('name').value.trim();
    
    if (name) {
        formStatus.textContent = Təşəkkür edirik, ${name}! Mesajınız uğurla göndərildi.;
        contactForm.reset();
        
        setTimeout(() => {
            formStatus.textContent = '';
        }, 5000);
    }
});