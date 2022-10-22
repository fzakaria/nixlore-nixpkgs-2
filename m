From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayqt, qtgreet: init
Date: Sat, 22 Oct 2022 15:19:42 +0000
Message-ID: <195371.rc1002507765@nixpkgs.nixlore.dev>
In-Reply-To: <195371.rc1002210436@nixpkgs.nixlore.dev>
References: <195371@nixpkgs.nixlore.dev> <195371.rc1002210436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195371#discussion_r1002507765
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/greetd/qtgreet/default.nix b/pkgs/applications/display-managers/greetd/qtgreet/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  qtbase,
> +  json_c,
> +  wlroots,
> +  wayqt,
> +  wayland,
> +  pixman
> +}:

> that's usually for good reason

How can you even _know_ there are good reasons at all, whereas your definitive argument is "Formatting is subjective", seconded by "let me do whatever I want"?
