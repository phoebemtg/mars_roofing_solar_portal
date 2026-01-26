module.exports = {
    content: [
      './app/views/**/*.html.erb',
      './app/helpers/**/*.rb',
      './app/assets/stylesheets/**/*.css',
      './app/javascript/**/*.js'
    ],
    theme: {
      extend: {
        colors: {
          'mars-red': '#dc2626',
          'mars-dark': '#1f2937',
          'mars-light': '#f9fafb',
        }
      }
    }
  }