import { Controller } from '@hotwired/stimulus'

export default class extends Controller {
  static targets = ['count']

  connect() {
    this.update()
  }

  update() {
    this.countTarget.textContent = this.element.querySelectorAll(
      'tbody .nested-form-wrapper:not(.d-none)'
    ).length
  }
}
