From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gtk settings not respected in plasma wayland session
Date: Mon, 17 Jan 2022 01:08:06 +0000
Message-ID: <152914.c1014026466@nixpkgs.nixlore.dev>
In-Reply-To: <152914@nixpkgs.nixlore.dev>
References: <152914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152914#issuecomment-1014026466
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seem like <strike>4</strike> 3 different issues:

* The font is rendered badly
* <strike>GTK 4 apps do not run (But adwaita do?)</strike>
* GTK_THEME is not set by plasma
* The color theme is not passed to <strike>Adwaita</strike> GTK4 apps
