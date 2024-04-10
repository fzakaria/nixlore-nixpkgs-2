From: "wiggleforlife" <wiggleforlife@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki-bin: input methods do not work
Date: Wed, 10 Apr 2024 23:14:24 +0000
Message-ID: <147989.c2048581644@nixpkgs.nixlore.dev>
In-Reply-To: <147989@nixpkgs.nixlore.dev>
References: <147989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147989#issuecomment-2048581644
X-GitHub-Login: wiggleforlife
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `QT_IM_MODULE=fcitx anki` is working for me on Fcitx5 + KDE6 on Wayland. If I [force Wayland](https://docs.ankiweb.net/platform/linux/wayland.html) for Anki, this also fixes fcitx.
