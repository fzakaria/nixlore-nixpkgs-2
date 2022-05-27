From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.slack-sdk: 3.16.2 -> 3.17.0
Date: Fri, 27 May 2022 18:21:00 +0000
Message-ID: <174957.rc883882004@nixpkgs.nixlore.dev>
In-Reply-To: <174957.rc883724438@nixpkgs.nixlore.dev>
References: <174957@nixpkgs.nixlore.dev> <174957.rc883724438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174957#discussion_r883882004
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
> @@ -29,7 +29,7 @@ buildPythonPackage rec {
>      owner = "slackapi";
>      repo = "python-slack-sdk";
>      rev = "refs/tags/v${version}";

This was added by @r-ryantm. I guess that `refs/tags/` would be back with the next update.
