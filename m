From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: enable experimental features
Date: Mon, 18 Sep 2023 05:09:24 +0000
Message-ID: <251115.c1722764146@nixpkgs.nixlore.dev>
In-Reply-To: <251115@nixpkgs.nixlore.dev>
References: <251115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251115#issuecomment-1722764146
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have broken workspace in waybar AGAIN after upgrading your system, please be aware that [Hyprland has removed `wlr-ext-workspace` support](https://github.com/hyprwm/Hyprland/commit/bb0933437f4602080a66cc877fee36dce8dcb3ff). You are recommended to [switch back to `hyprland/workspaces`](https://github.com/hyprwm/Hyprland/releases/tag/v0.29.1) again.
