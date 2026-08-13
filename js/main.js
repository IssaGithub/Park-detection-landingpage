document.addEventListener('DOMContentLoaded', function() {
    
    // Mobile Menu Toggle
    const mobileMenuBtn = document.getElementById('mobileMenuBtn');
    const navLinks = document.querySelector('.nav-links');
    const navButtons = document.querySelector('.nav-buttons');
    
    if (mobileMenuBtn) {
        mobileMenuBtn.addEventListener('click', function() {
            this.classList.toggle('active');
            navLinks.classList.toggle('mobile-active');
            navButtons.classList.toggle('mobile-active');
        });
    }
    
    // Navbar scroll effect
    const navbar = document.querySelector('.navbar');
    let lastScroll = 0;
    
    window.addEventListener('scroll', function() {
        const currentScroll = window.pageYOffset;
        
        if (currentScroll > 50) {
            navbar.style.boxShadow = 'var(--shadow-md)';
            navbar.style.padding = '0.5rem 0';
        } else {
            navbar.style.boxShadow = 'none';
            navbar.style.padding = '1rem 0';
        }
        
        lastScroll = currentScroll;
    });
    
    // Modal functionality
    const loginModal = document.getElementById('loginModal');
    const registerModal = document.getElementById('registerModal');
    const loginBtn = document.getElementById('loginBtn');
    const registerBtn = document.getElementById('registerBtn');
    const switchToRegister = document.getElementById('switchToRegister');
    const switchToLogin = document.getElementById('switchToLogin');
    
    function openModal(modal) {
        modal.classList.add('active');
        document.body.style.overflow = 'hidden';
    }
    
    function closeModal(modal) {
        modal.classList.remove('active');
        document.body.style.overflow = '';
    }
    
    function closeAllModals() {
        closeModal(loginModal);
        closeModal(registerModal);
    }
    
    if (loginBtn) {
        loginBtn.addEventListener('click', function(e) {
            e.preventDefault();
            openModal(loginModal);
        });
    }
    
    if (registerBtn) {
        registerBtn.addEventListener('click', function(e) {
            e.preventDefault();
            openModal(registerModal);
        });
    }
    
    if (switchToRegister) {
        switchToRegister.addEventListener('click', function(e) {
            e.preventDefault();
            closeModal(loginModal);
            setTimeout(() => openModal(registerModal), 200);
        });
    }
    
    if (switchToLogin) {
        switchToLogin.addEventListener('click', function(e) {
            e.preventDefault();
            closeModal(registerModal);
            setTimeout(() => openModal(loginModal), 200);
        });
    }
    
    // Close modal on overlay click or close button
    document.querySelectorAll('.modal').forEach(modal => {
        const overlay = modal.querySelector('.modal-overlay');
        const closeBtn = modal.querySelector('.modal-close');
        
        if (overlay) {
            overlay.addEventListener('click', () => closeModal(modal));
        }
        
        if (closeBtn) {
            closeBtn.addEventListener('click', () => closeModal(modal));
        }
    });
    
    // Close modal on Escape key
    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape') {
            closeAllModals();
        }
    });
    
    // FAQ Accordion
    const faqItems = document.querySelectorAll('.faq-item');
    
    faqItems.forEach(item => {
        const question = item.querySelector('.faq-question');
        
        question.addEventListener('click', function() {
            const isActive = item.classList.contains('active');
            
            // Close all other items
            faqItems.forEach(otherItem => {
                otherItem.classList.remove('active');
            });
            
            // Toggle current item
            if (!isActive) {
                item.classList.add('active');
            }
        });
    });
    
    // Toast notification
    const toast = document.getElementById('successToast');
    
    function showToast(title, message) {
        const toastTitle = toast.querySelector('.toast-title');
        const toastMessage = toast.querySelector('.toast-message');
        
        if (title) toastTitle.textContent = title;
        if (message) toastMessage.textContent = message;
        
        toast.classList.add('show');
        
        setTimeout(() => {
            toast.classList.remove('show');
        }, 4000);
    }
    
    // Form validation and submission
    function validateEmail(email) {
        const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        return re.test(email);
    }
    
    function showFieldError(field, message) {
        field.style.borderColor = 'var(--danger)';
        
        let errorEl = field.parentNode.querySelector('.field-error');
        if (!errorEl) {
            errorEl = document.createElement('span');
            errorEl.className = 'field-error';
            errorEl.style.cssText = 'color: var(--danger); font-size: 0.75rem; margin-top: 0.25rem;';
            field.parentNode.appendChild(errorEl);
        }
        errorEl.textContent = message;
    }
    
    function clearFieldError(field) {
        field.style.borderColor = '';
        const errorEl = field.parentNode.querySelector('.field-error');
        if (errorEl) {
            errorEl.remove();
        }
    }
    
    // Order form submission
    const orderForm = document.getElementById('orderForm');
    
    if (orderForm) {
        orderForm.addEventListener('submit', function(e) {
            e.preventDefault();
            
            let isValid = true;
            const formData = new FormData(this);
            
            // Validate required fields
            const requiredFields = ['companyName', 'firstName', 'lastName', 'email', 'parkingSpots'];
            
            requiredFields.forEach(fieldName => {
                const field = this.querySelector(`[name="${fieldName}"]`);
                const value = formData.get(fieldName);
                
                clearFieldError(field);
                
                if (!value || value.trim() === '') {
                    showFieldError(field, 'Dieses Feld ist erforderlich');
                    isValid = false;
                } else if (fieldName === 'email' && !validateEmail(value)) {
                    showFieldError(field, 'Bitte geben Sie eine gültige E-Mail-Adresse ein');
                    isValid = false;
                }
            });
            
            // Check privacy checkbox
            const privacyCheckbox = this.querySelector('[name="privacy"]');
            if (!privacyCheckbox.checked) {
                isValid = false;
                privacyCheckbox.parentNode.style.color = 'var(--danger)';
            } else {
                privacyCheckbox.parentNode.style.color = '';
            }
            
            if (isValid) {
                // Simulate form submission
                const submitBtn = this.querySelector('button[type="submit"]');
                const originalText = submitBtn.innerHTML;
                
                submitBtn.disabled = true;
                submitBtn.innerHTML = '<span>Wird gesendet...</span>';
                
                setTimeout(() => {
                    submitBtn.disabled = false;
                    submitBtn.innerHTML = originalText;
                    
                    // Reset form
                    this.reset();
                    
                    // Show success message
                    showToast('Anfrage gesendet!', 'Wir melden uns innerhalb von 24 Stunden.');
                    
                    // Scroll to top of form
                    this.scrollIntoView({ behavior: 'smooth', block: 'start' });
                }, 1500);
            }
        });
        
        // Clear errors on input
        orderForm.querySelectorAll('input, select, textarea').forEach(field => {
            field.addEventListener('input', () => clearFieldError(field));
        });
    }
    
    // Login form submission
    const loginForm = document.getElementById('loginForm');
    
    if (loginForm) {
        loginForm.addEventListener('submit', function(e) {
            e.preventDefault();
            
            const email = this.querySelector('[name="email"]').value;
            const password = this.querySelector('[name="password"]').value;
            
            if (!email || !password) {
                showToast('Fehler', 'Bitte füllen Sie alle Felder aus.');
                return;
            }
            
            if (!validateEmail(email)) {
                showToast('Fehler', 'Bitte geben Sie eine gültige E-Mail ein.');
                return;
            }
            
            // Simulate login
            const submitBtn = this.querySelector('button[type="submit"]');
            submitBtn.disabled = true;
            submitBtn.textContent = 'Wird angemeldet...';
            
            setTimeout(() => {
                submitBtn.disabled = false;
                submitBtn.textContent = 'Anmelden';
                
                closeModal(loginModal);
                showToast('Willkommen!', 'Sie wurden erfolgreich angemeldet.');
                
                this.reset();
            }, 1500);
        });
    }
    
    // Register form submission
    const registerForm = document.getElementById('registerForm');
    
    if (registerForm) {
        registerForm.addEventListener('submit', function(e) {
            e.preventDefault();
            
            const firstName = this.querySelector('[name="firstName"]').value;
            const lastName = this.querySelector('[name="lastName"]').value;
            const email = this.querySelector('[name="email"]').value;
            const password = this.querySelector('[name="password"]').value;
            const privacy = this.querySelector('[name="privacy"]').checked;
            
            if (!firstName || !lastName || !email || !password) {
                showToast('Fehler', 'Bitte füllen Sie alle erforderlichen Felder aus.');
                return;
            }
            
            if (!validateEmail(email)) {
                showToast('Fehler', 'Bitte geben Sie eine gültige E-Mail ein.');
                return;
            }
            
            if (password.length < 8) {
                showToast('Fehler', 'Das Passwort muss mindestens 8 Zeichen haben.');
                return;
            }
            
            if (!privacy) {
                showToast('Fehler', 'Bitte stimmen Sie den AGB und der Datenschutzerklärung zu.');
                return;
            }
            
            // Simulate registration
            const submitBtn = this.querySelector('button[type="submit"]');
            submitBtn.disabled = true;
            submitBtn.textContent = 'Konto wird erstellt...';
            
            setTimeout(() => {
                submitBtn.disabled = false;
                submitBtn.textContent = 'Konto erstellen';
                
                closeModal(registerModal);
                showToast('Willkommen!', 'Ihr Konto wurde erfolgreich erstellt.');
                
                this.reset();
            }, 1500);
        });
    }
    
    // Smooth scroll for anchor links
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function(e) {
            const targetId = this.getAttribute('href');
            
            // Skip if it's a modal trigger or empty hash
            if (targetId === '#' || targetId === '#login' || targetId === '#register') {
                return;
            }
            
            const targetElement = document.querySelector(targetId);
            
            if (targetElement) {
                e.preventDefault();
                
                // Close mobile menu if open
                if (mobileMenuBtn) {
                    mobileMenuBtn.classList.remove('active');
                    navLinks.classList.remove('mobile-active');
                    navButtons.classList.remove('mobile-active');
                }
                
                const navbarHeight = navbar.offsetHeight;
                const targetPosition = targetElement.getBoundingClientRect().top + window.pageYOffset - navbarHeight - 20;
                
                window.scrollTo({
                    top: targetPosition,
                    behavior: 'smooth'
                });
            }
        });
    });
    
    // Intersection Observer for animations
    const observerOptions = {
        threshold: 0.1,
        rootMargin: '0px 0px -50px 0px'
    };
    
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.classList.add('animate-in');
                observer.unobserve(entry.target);
            }
        });
    }, observerOptions);
    
    // Observe elements for animation
    document.querySelectorAll('.feature-card, .step, .pricing-card, .faq-item').forEach(el => {
        el.style.opacity = '0';
        el.style.transform = 'translateY(20px)';
        el.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
        observer.observe(el);
    });
    
    // Add animate-in class styles
    const style = document.createElement('style');
    style.textContent = `
        .animate-in {
            opacity: 1 !important;
            transform: translateY(0) !important;
        }
    `;
    document.head.appendChild(style);
    
    // Pricing card selection
    document.querySelectorAll('.pricing-card .btn').forEach(btn => {
        btn.addEventListener('click', function(e) {
            e.preventDefault();
            
            const card = this.closest('.pricing-card');
            const packageName = card.querySelector('h3').textContent;
            
            // Update package select in order form
            const packageSelect = document.getElementById('package');
            if (packageSelect) {
                const optionValue = packageName.toLowerCase();
                for (let option of packageSelect.options) {
                    if (option.value === optionValue) {
                        packageSelect.value = optionValue;
                        break;
                    }
                }
            }
            
            // Scroll to order form
            const orderSection = document.getElementById('order');
            if (orderSection) {
                const navbarHeight = navbar.offsetHeight;
                const targetPosition = orderSection.getBoundingClientRect().top + window.pageYOffset - navbarHeight - 20;
                
                window.scrollTo({
                    top: targetPosition,
                    behavior: 'smooth'
                });
            }
        });
    });
    
    // Simulate parking violation detection animation
    const violationSpot = document.querySelector('.parking-spot.violation');
    
    if (violationSpot) {
        setInterval(() => {
            violationSpot.style.animation = 'none';
            violationSpot.offsetHeight; // Trigger reflow
            violationSpot.style.animation = 'violationPulse 1.5s infinite';
        }, 3000);
    }
    
    // Add mobile navigation styles
    const mobileStyle = document.createElement('style');
    mobileStyle.textContent = `
        @media (max-width: 768px) {
            .nav-links.mobile-active,
            .nav-buttons.mobile-active {
                display: flex !important;
                flex-direction: column;
                position: absolute;
                top: 100%;
                left: 0;
                right: 0;
                background: var(--white);
                padding: 1rem;
                box-shadow: var(--shadow-lg);
                border-top: 1px solid var(--gray-100);
            }
            
            .nav-links.mobile-active {
                gap: 0.5rem;
            }
            
            .nav-links.mobile-active a {
                padding: 0.75rem 1rem;
                border-radius: var(--radius);
            }
            
            .nav-links.mobile-active a:hover {
                background: var(--gray-50);
            }
            
            .nav-buttons.mobile-active {
                top: calc(100% + 180px);
                border-top: none;
                padding-top: 0;
            }
            
            .mobile-menu-btn.active span:nth-child(1) {
                transform: rotate(45deg) translate(5px, 5px);
            }
            
            .mobile-menu-btn.active span:nth-child(2) {
                opacity: 0;
            }
            
            .mobile-menu-btn.active span:nth-child(3) {
                transform: rotate(-45deg) translate(6px, -6px);
            }
        }
    `;
    document.head.appendChild(mobileStyle);

});
