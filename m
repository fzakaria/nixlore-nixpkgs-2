From: "toxx1220" <toxx1220@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: psst: displays a blank screen on KDE Wayland
Date: Fri, 17 May 2024 22:33:42 +0000
Message-ID: <220297.c2118454532@nixpkgs.nixlore.dev>
In-Reply-To: <220297@nixpkgs.nixlore.dev>
References: <220297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220297#issuecomment-2118454532
X-GitHub-Login: toxx1220
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here. Plasma6 with Wayland
`(psst-gui:12137): Gtk-CRITICAL **: 00:26:51.284: gtk_window_set_default_size: assertion 'width >= -1' failed`
![image](https://github.com/NixOS/nixpkgs/assets/72546914/289682e7-c1c9-4103-b697-b4a1a80d3313)
![image](https://github.com/NixOS/nixpkgs/assets/72546914/e773b95a-fa67-4238-add8-a22e5a9ace06)
Package: `psst-unstable-2024-04-01`
