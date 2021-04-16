From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Fri, 16 Apr 2021 10:42:11 +0000
Message-ID: <119555.rc614741958@nixpkgs.nixlore.dev>
In-Reply-To: <119555@nixpkgs.nixlore.dev>
References: <119555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119555#discussion_r614741958
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -394,10 +394,6 @@ in
>      '';
>    };
>  
> -  mimemagic = attrs: {

It looks like there were 2 of these locally so I removed the oldest
