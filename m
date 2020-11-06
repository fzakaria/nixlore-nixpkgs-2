From: "CoelacanthusHex" <CoelacanthusHex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please add the input method Fcitx5.
Date: Fri, 06 Nov 2020 12:49:13 +0000
Message-ID: <102626.c723063749@nixpkgs.nixlore.dev>
In-Reply-To: <102626@nixpkgs.nixlore.dev>
References: <102626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102626#issuecomment-723063749
X-GitHub-Login: CoelacanthusHex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alissa42 you seem losing some source/package
https://github.com/fcitx/libime （as dep of Chinese add-ons
https://github.com/fcitx/xcb-imdkit （as dep，a basic IME lib）
https://github.com/fcitx/fcitx5-lua （provide lua support）
https://github.com/fcitx/libime-jyutping （provide better 粵語 support）
https://github.com/fcitx/fcitx5-m17n
https://github.com/fcitx/fcitx5-libthai
https://github.com/fcitx/fcitx5-sayura
https://github.com/fcitx/fcitx5-table-other
https://github.com/fcitx/fcitx5-table-extra
https://github.com/fcitx/fcitx5-chewing （for traditional Chinese）
https://github.com/fcitx/fcitx5-zhuyin （also）
