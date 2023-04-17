From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] router: init at 1.14.0
Date: Mon, 17 Apr 2023 15:02:20 +0000
Message-ID: <226298.rc1168861572@nixpkgs.nixlore.dev>
In-Reply-To: <226298.rc1168854050@nixpkgs.nixlore.dev>
References: <226298@nixpkgs.nixlore.dev> <226298.rc1168854050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226298#discussion_r1168861572
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/router/librusty_v8.nix b/pkgs/servers/http/router/librusty_v8.nix
> @@ -0,0 +1,21 @@
> +# auto-generated file -- DO NOT EDIT!

No idea. That was in pkgs/development/web/deno/librusty_v8.nix. I'll remove the comment.
