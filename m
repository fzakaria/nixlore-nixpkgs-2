From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss-bridge: 2020-11-10 -> 2021-04-25
Date: Fri, 07 May 2021 14:31:46 +0000
Message-ID: <122022.rc628257160@nixpkgs.nixlore.dev>
In-Reply-To: <122022.patch.765b9672e159@nixpkgs.nixlore.dev>
References: <122022@nixpkgs.nixlore.dev> <122022.patch.765b9672e159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122022#discussion_r628257160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/rss-bridge/default.nix b/pkgs/servers/web-apps/rss-bridge/default.nix
> @@ -2,13 +2,13 @@

Please remove config, pkgs and ``...`` from inputs.
