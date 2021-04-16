From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Fri, 16 Apr 2021 11:24:57 +0000
Message-ID: <119555.rc614764152@nixpkgs.nixlore.dev>
In-Reply-To: <119555.rc614741958@nixpkgs.nixlore.dev>
References: <119555@nixpkgs.nixlore.dev> <119555.rc614741958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119555#discussion_r614764152
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -394,10 +394,6 @@ in
>      '';
>    };
>  
> -  mimemagic = attrs: {

This was fixed in master yesterday. You should have rebased onto origin/master instead of fixing this yourself.
