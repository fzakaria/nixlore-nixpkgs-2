From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fcitx5*: update fcitx5 and its plugins
Date: Thu, 03 Feb 2022 11:17:54 +0000
Message-ID: <157954.r871697860@nixpkgs.nixlore.dev>
In-Reply-To: <157954@nixpkgs.nixlore.dev>
References: <157954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157954#pullrequestreview-871697860
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 157954` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.fcitx5-qt
- libsForQt514.fcitx5-qt

  16 packages built:

- fcitx5
- fcitx5-chewing
- fcitx5-chinese-addons
- fcitx5-configtool
- fcitx5-gtk
- fcitx5-hangul
- fcitx5-lua
- fcitx5-m17n
- fcitx5-mozc
- fcitx5-rime
- fcitx5-table-extra
- fcitx5-table-other
- fcitx5-unikey
- fcitx5-with-addons
- libime
- libsForQt5.fcitx5-qt (libsForQt515.fcitx5-qt ,plasma5Packages.fcitx5-qt)

Change log: [5.0.13](https://groups.google.com/g/fcitx/c/PPYLyVsR5SQ), [5.0.14](https://groups.google.com/g/fcitx/c/L_F3fRsCKzY)

Simplified Chinese input with fcitx5-chinese-addons works for me (will merge this a day later if there are no objections).

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
