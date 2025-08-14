import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["description", "placeholder", "image"]
  
  connect() {
    this.showPlaceholder()
  }
  
  toggleDescription() {
    if (this.descriptionTarget.style.display === 'none' || this.descriptionTarget.style.display === '') {
      this.showDescription()
    } else {
      this.hideDescription()
    }
  }
  
  showDescription() {
    this.descriptionTarget.style.display = 'block'
    this.placeholderTarget.style.display = 'none'
    this.imageTarget.style.opacity = '0.8'
  }
  
  hideDescription() {
    this.descriptionTarget.style.display = 'none'
    this.placeholderTarget.style.display = 'block'
    this.imageTarget.style.opacity = '1'
  }
  
  showPlaceholder() {
    this.descriptionTarget.style.display = 'none'
    this.placeholderTarget.style.display = 'block'
    this.imageTarget.style.opacity = '1'
  }
  
  // Hover effects
  mouseEnter() {
    this.imageTarget.style.opacity = '0.8'
  }
  
  mouseLeave() {
    if (this.descriptionTarget.style.display === 'none') {
      this.imageTarget.style.opacity = '1'
    }
  }
}
