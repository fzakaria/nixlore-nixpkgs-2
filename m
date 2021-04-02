From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ydotool: 0.1.8 -> 2021-01-20
Date: Fri, 02 Apr 2021 23:57:01 +0000
Message-ID: <118364.rc606513889@nixpkgs.nixlore.dev>
In-Reply-To: <118364.patch.93f9883a054b@nixpkgs.nixlore.dev>
References: <118364@nixpkgs.nixlore.dev> <118364.patch.93f9883a054b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118364#discussion_r606513889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6096,6 +6096,7 @@ in
>  
>    ispell = callPackage ../tools/text/ispell {};
>  
> +  iodash = callPackage ../development/libraries/iodash { };

Please sort this into a fitting category and sort there alphabetically.
