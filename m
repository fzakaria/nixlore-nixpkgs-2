From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simple-dlna-browser: Add new package
Date: Fri, 13 Jan 2023 14:32:21 +0000
Message-ID: <209769.rc1069529794@nixpkgs.nixlore.dev>
In-Reply-To: <209769.rc1069404857@nixpkgs.nixlore.dev>
References: <209769@nixpkgs.nixlore.dev> <209769.rc1069404857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209769#discussion_r1069529794
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/simple-dlna-browser/default.nix b/pkgs/tools/networking/simple-dlna-browser/default.nix
> @@ -0,0 +1,54 @@
> +{ pkgs, lib, makeWrapper, ...}:

268feff cleaned up the args, sorted and commented them
