From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: Add Wayland support; format drv
Date: Sun, 09 Apr 2023 12:42:09 +0000
Message-ID: <221180.c1501121148@nixpkgs.nixlore.dev>
In-Reply-To: <221180@nixpkgs.nixlore.dev>
References: <221180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221180#issuecomment-1501121148
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work fine on my hyprland with `SDL_VIDEODRIVER=wayland factorio`
```sh
Window 542f650 -> Factorio 1.1.77:
	mapped: 1
	hidden: 0
	at: 2099,21
	size: 457,696
	workspace: 2 (2)
	floating: 0
	monitor: 0
	class: .factorio-wrapped
	title: Factorio 1.1.77
	pid: 20161
	xwayland: 0
	pinned: 0
	fullscreen: 0
	fullscreenmode: 0
	fakefullscreen: 0
	grouped: 0
	swallowing: 0
```
