From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.8.0
Date: Tue, 18 Apr 2023 05:47:12 +0000
Message-ID: <199379.rc1169519127@nixpkgs.nixlore.dev>
In-Reply-To: <199379.rc1169211471@nixpkgs.nixlore.dev>
References: <199379@nixpkgs.nixlore.dev> <199379.rc1169211471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199379#discussion_r1169519127
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix b/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix
> @@ -0,0 +1,58 @@
> +{ lib
> +, mkDerivation

#180841 seems to suggest that it's deprecated, or about to be.
