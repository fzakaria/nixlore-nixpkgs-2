From: "ndarwincorn" <ndarwincorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.cdktf-cli: init at 0.0.19
Date: Fri, 16 Oct 2020 14:02:36 +0000
Message-ID: <99602.rc506458522@nixpkgs.nixlore.dev>
In-Reply-To: <99602.rc505615220@nixpkgs.nixlore.dev>
References: <99602@nixpkgs.nixlore.dev> <99602.rc505615220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99602#discussion_r506458522
X-GitHub-Login: ndarwincorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
> @@ -17,6 +17,7 @@
>  , "bower2nix"
>  , "browserify"
>  , "castnow"
> +, {"cdktf-cli": "next"}

Makes sense to me, and thanks much for the feedback. I've amended the commit and rebased from current HEAD of the master branch.
