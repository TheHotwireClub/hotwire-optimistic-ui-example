import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["template"];

  apply() {
    const templateClone = this.templateTarget.content.cloneNode(true);

    document.body.appendChild(templateClone);
  }
}

// TODO custom stream action to increment cart counter https://turbo.hotwired.dev/handbook/streams#custom-actions
