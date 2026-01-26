import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["categorySelect", "serviceCategory"]

  connect() {
    this.updateCategories()
    this.updateRadioStyles()
  }

  updateCategories() {
    const selected = this.serviceCategoryTargets.find(r => r.checked)?.value
    if (!selected) return
    
    const select = this.categorySelectTarget
    select.innerHTML = '<option value="">Select an issue category...</option>'

    const categories = selected === 'roofing' ? [
      "Leak / Water intrusion",
      "Missing or damaged shingles / tiles", 
      "Storm damage",
      "Roof inspection",
      "Roof replacement",
      "Gutter or flashing issue",
      "Structural concern / sagging",
      "Warranty claim",
      "General maintenance"
    ] : [
      "System not producing power",
      "Inverter issue",
      "Monitoring / app not updating",
      "Panel damage",
      "Electrical issue",
      "Battery issue",
      "New installation inquiry",
      "Solar inspection",
      "Warranty claim"
    ]
    
    categories.forEach(cat => select.add(new Option(cat, cat)))
    this.updateRadioStyles()
  }

  updateRadioStyles() {
    // Update all radio button styles
    document.querySelectorAll('input[type="radio"]').forEach(radio => {
      const label = document.querySelector(`label[for="${radio.id}"]`)
      if (label) {
        if (radio.checked) {
          label.classList.add('border-gray-900', 'text-gray-900')
          label.classList.remove('border-gray-200', 'text-gray-500')
        } else {
          label.classList.add('border-gray-200', 'text-gray-500')
          label.classList.remove('border-gray-900', 'text-gray-900')
        }
      }
    })
  }
}