import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["dialog", "form"]

  connect() {
    console.log("Modal controller connected")
  }

  open(event) {
    if (event) event.preventDefault()
    this.dialogTarget.classList.remove("hidden")
    document.body.classList.add("overflow-hidden")
  }

  close(event) {
    if (event) event.preventDefault()
    this.dialogTarget.classList.add("hidden")
    document.body.classList.remove("overflow-hidden")
  }

  handleSuccess(event) {
    if (event.detail.success) {
      this.close()
      this.formTarget.reset()

    }
  }
}
