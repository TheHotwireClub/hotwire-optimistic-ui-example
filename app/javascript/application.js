// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails";
import "controllers";

Turbo.StreamActions.updateCartItemsCount = function () {
  document.querySelector(this.target).innerText = this.getAttribute("count");
};
