From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen goes black with Looking Glass since 22.11 (NVIDIA+GNOME)
Date: Tue, 13 Dec 2022 17:23:23 +0000
Message-ID: <205915.c1349159150@nixpkgs.nixlore.dev>
In-Reply-To: <205915@nixpkgs.nixlore.dev>
References: <205915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205915#issuecomment-1349159150
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your NixOS version has an [older GNOME Shell version](https://github.com/NixOS/nixpkgs/blob/e8ec26f41fd94805d8fbf2552d8e7a449612c08e/pkgs/desktops/gnome/core/gnome-shell/default.nix#L71). Could you please try with https://github.com/NixOS/nixpkgs/pull/205135?
