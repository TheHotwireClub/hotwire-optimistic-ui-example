import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["template"];

  apply() {
    const templateClone = this.templateTarget.content.cloneNode(true);

    document.body.appendChild(templateClone);
  }

  refresh() {
    document.body.insertAdjacentHTML(
      "beforeend",
      '<turbo-stream action="refresh"></turbo-stream>',
    );
  }
}
