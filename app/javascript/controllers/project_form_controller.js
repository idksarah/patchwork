import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="project-form"
export default class extends Controller {
  static targets = ["startForm"]
  showStart() {
    this.startFormTarget.classList.remove("hidden")
  }
  connect() {
  }
}
