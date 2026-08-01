(() => {
  const header = document.querySelector('.site-header');
  const onScroll = () => header?.classList.toggle('is-scrolled', window.scrollY > 16);
  onScroll();
  window.addEventListener('scroll', onScroll, { passive: true });

  const revealTargets = document.querySelectorAll('.section-head, .contact-info, .contact-form, footer');
  revealTargets.forEach(el => el.classList.add('reveal'));
  document.querySelectorAll('.service-grid, .price-grid, .portfolio-grid, .stats').forEach(el => el.classList.add('reveal-stagger'));

  if (!('IntersectionObserver' in window)) {
    document.querySelectorAll('.reveal, .reveal-stagger').forEach(el => el.classList.add('is-visible'));
    return;
  }
  const observer = new IntersectionObserver(entries => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        entry.target.classList.add('is-visible');
        observer.unobserve(entry.target);
      }
    });
  }, { threshold: 0.14, rootMargin: '0px 0px -45px' });
  document.querySelectorAll('.reveal, .reveal-stagger').forEach(el => observer.observe(el));
})();
