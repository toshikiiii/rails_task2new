// Rails の標準機能
import Rails from "@rails/ujs";
import Turbolinks from "turbolinks";
import * as ActiveStorage from "@rails/activestorage";
import "channels";

// CSS は必要なものだけ読み込む
import "../stylesheets/application"; // 共通 CSS
// import "../stylesheets/reservations.css"; // 必要なら作成してコメント解除

Rails.start();
Turbolinks.start();
ActiveStorage.start();

// ================================
// ユーザーメニューのドロップダウン
// ================================
function setupUserMenu() {
  const userName = document.getElementById("user-name");
  const menu = document.getElementById("dropdown-menu");

  // 存在しなければ何もしない
  if (!userName || !menu) return;

  // クリックで開閉
  userName.addEventListener("click", function(e) {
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

// turbolinks が読み込まれたタイミングで実行
document.addEventListener("turbolinks:load", setupUserMenu);