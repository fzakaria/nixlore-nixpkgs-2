From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gotosocial: init
Date: Tue, 23 May 2023 06:42:08 +0000
Message-ID: <232862.rc1201612857@nixpkgs.nixlore.dev>
In-Reply-To: <232862.rc1200948583@nixpkgs.nixlore.dev>
References: <232862@nixpkgs.nixlore.dev> <232862.rc1200948583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232862#discussion_r1201612857
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gotosocial.nix b/nixos/modules/services/web-apps/gotosocial.nix
> @@ -0,0 +1,176 @@
> [...]
> +          "CAP_SYS_TTY_CONFIG"
> +          "CAP_MAC_ADMIN"
> +          "CAP_MAC_OVERRIDE"
> +          "CAP_NET_ADMIN"
> +          "CAP_NET_BROADCAST"
> +          "CAP_NET_RAW"
> +          "CAP_SYS_ADMIN"
> +          "CAP_SYS_PTRACE"

Removed.
