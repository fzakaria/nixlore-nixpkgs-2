From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zf: init at 0.8.0
Date: Mon, 27 Mar 2023 14:55:03 +0000
Message-ID: <222580.rc1149376408@nixpkgs.nixlore.dev>
In-Reply-To: <222580.rc1148169511@nixpkgs.nixlore.dev>
References: <222580@nixpkgs.nixlore.dev> <222580.rc1148169511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222580#discussion_r1149376408
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zf/default.nix b/pkgs/tools/misc/zf/default.nix
> @@ -0,0 +1,44 @@
> +{
> +  lib,

I could not care less about which formatter is picked as long as one is picked and we don't need to talk about it any more. I happen to like alejandra but mostly because it seems to me like its the one closet to being accepted.
