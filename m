From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.6.4 -> 2.6.6
Date: Mon, 14 Jun 2021 14:53:31 +0000
Message-ID: <126828.rc651021784@nixpkgs.nixlore.dev>
In-Reply-To: <126828.patch.928ade7e7985@nixpkgs.nixlore.dev>
References: <126828@nixpkgs.nixlore.dev> <126828.patch.928ade7e7985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126828#discussion_r651021784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -43,13 +43,13 @@ with lib;

It would be nice if you could drop the unused buildInputs that the bot found.
