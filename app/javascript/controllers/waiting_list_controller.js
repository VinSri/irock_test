import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
    static targets = ["email", "emailError", "submit"]
    
    validateEmail() {
        const email = this.emailTarget.value
        const errorEl = this.emailErrorTarget
        const submitBtn = this.submitTarget

        if (email === "" ) {
            errorEl.textContent = "Please provide a valid email address"
            submitBtn.disabled = true
        } else if (!email.includes("@")) {
            errorEl.textContent = "The email must have an @ character"
            submitBtn.disabled = true
        } else {
            errorEl.textContent = ""
            submitBtn.disabled = false
        }
    }
}