import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["display"]
  static values = { mode: String, sessionId: Number }

  connect() {
    this.seconds = 0
    this.interval = setInterval(() => {
      this.seconds++
      this.render()
    }, 1000)
  }

  render() {
    const min = String(Math.floor(this.seconds / 60)).padStart(2, "0")
    const sec = String(this.seconds % 60).padStart(2, "0")
    this.displayTarget.textContent = `${min}:${sec}`
  }

  pause() {
    clearInterval(this.interval)
  }

  finish() {
    fetch(`/focus_sessions/${this.sessionIdValue}`, {
      method: "PATCH",
      headers: { "Content-Type": "application/json", "X-CSRF-Token": document.querySelector("meta[name='csrf-token']").content },
      body: JSON.stringify({ total_seconds: this.seconds })
    }).then(() => window.location = "/")
  }
}
