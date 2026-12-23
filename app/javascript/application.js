// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

// Bootstrap — instância ÚNICA via importmap (correção nº 6,
// minoria ii): o namespace é importado com nome porque o código
// abaixo usa bootstrap.Popover/bootstrap.Tooltip; antes, quem
// respondia por esse nome era o bundle global do CDN no layout,
// que duplicava os handlers do ESM e quebrava o clique dos menus.
import '@popperjs/core'
import * as bootstrap from 'bootstrap'

// Chartkick (already loaded via cdn in layout)

// Custom functions
document.addEventListener('DOMContentLoaded', function() {
  // Initialize Bootstrap popovers and tooltips
  document.querySelectorAll('[data-bs-toggle="popover"]').forEach(el => {
    new bootstrap.Popover(el)
  })

  document.querySelectorAll('[data-bs-toggle="tooltip"]').forEach(el => {
    new bootstrap.Tooltip(el)
  })

  // Add fade-in animation to cards
  document.querySelectorAll('.card').forEach(card => {
    card.classList.add('fade-in')
  })

  // Handle form submissions with loading state
  document.querySelectorAll('form').forEach(form => {
    form.addEventListener('submit', function() {
      const submitBtn = this.querySelector('button[type="submit"]')
      if (submitBtn) {
        submitBtn.disabled = true
        submitBtn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Loading...'
      }
    })
  })

  // Auto-close alerts after 5 seconds
  document.querySelectorAll('.alert:not(.alert-dismissible)').forEach(alert => {
    setTimeout(() => {
      alert.remove()
    }, 5000)
  })

  // Add confirmation to delete links
  document.querySelectorAll('a[data-method="delete"]').forEach(link => {
    link.addEventListener('click', function(e) {
      if (!confirm('Are you sure?')) {
        e.preventDefault()
      }
    })
  })

  // Smooth scroll to sections
  document.querySelectorAll('a[href^="#"]').forEach(link => {
    link.addEventListener('click', function(e) {
      const href = this.getAttribute('href')
      const target = document.querySelector(href)
      if (target) {
        e.preventDefault()
        target.scrollIntoView({
          behavior: 'smooth',
          block: 'start'
        })
      }
    })
  })
})

// Chart.js integration if needed
function initializeCharts() {
  // This can be expanded for additional charts
  console.log('Charts initialized')
}

// Export functions for use in views
window.WineRecommender = {
  initializeCharts: initializeCharts
}
