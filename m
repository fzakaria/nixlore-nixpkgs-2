From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pzip: init at 0.2.0
Date: Sun, 08 Oct 2023 09:37:49 +0000
Message-ID: <257498.rc1349662025@nixpkgs.nixlore.dev>
In-Reply-To: <257498.rc1338323213@nixpkgs.nixlore.dev>
References: <257498@nixpkgs.nixlore.dev> <257498.rc1338323213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257498#discussion_r1349662025
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pz/pzip/package.nix b/pkgs/by-name/pz/pzip/package.nix
> @@ -0,0 +1,34 @@
> +{ lib
> +, buildGo121Module

> It's just a matter of taste, anyway.

Definitely, as the guide is also only a reflection of the taste of some individual resp. a consensus of a group of individuals. Personally I don't care, i was recently just happy that there was a document stating _how_ something should be done, as otherwise there are lots of different "styles" in the nixpkgs.

Thus, please feel free to either ignore my comment or adjust the code to guidelines.
