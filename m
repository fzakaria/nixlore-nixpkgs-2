From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: Add wordpressPackages
Date: Thu, 19 May 2022 20:55:05 +0000
Message-ID: <173622.rc877533549@nixpkgs.nixlore.dev>
In-Reply-To: <173622.patch.2d435bf7cd98@nixpkgs.nixlore.dev>
References: <173622@nixpkgs.nixlore.dev> <173622.patch.2d435bf7cd98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173622#discussion_r877533549
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/packages/default.nix b/pkgs/servers/web-apps/wordpress/packages/default.nix
> @@ -0,0 +1,121 @@
> +{ lib, newScope }:

License header needs to be preserved
