
import Rails from "@rails/ujs"
import Turbolinks from "turbolinks"
import * as ActiveStorage from "@rails/activestorage"
import "channels"

Rails.start()
Turbolinks.start()
ActiveStorage.start()

function setupUserMenu() {
  const userName = document.getElementById("user-name");
  const menu = document.getElementById("dropdown-menu");
  if (!userName || !menu) return;

  // 既存イベントを削除
  userName.replaceWith(userName.cloneNode(true));

  const newUserName = document.getElementById("user-name");

  newUserName.addEventListener("click", function(e) {
    e.stopPropagation();
    menu.style.display = menu.style.display === "none" ? "block" : "none";
  });

  // 外クリックで閉じる
  document.addEventListener("click", function(e) {
    if (!newUserName.contains(e.target) && !menu.contains(e.target)) {
      menu.style.display = "none";
    }
  });
}

document.addEventListener("turbolinks:load", setupUserMenu);