From: "cburstedde" <cburstedde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] p4est, p4est-sc: init at current prev3-develop tip
Date: Sat, 26 Jun 2021 15:11:23 +0000
Message-ID: <128015.rc659178869@nixpkgs.nixlore.dev>
In-Reply-To: <128015.rc658218312@nixpkgs.nixlore.dev>
References: <128015@nixpkgs.nixlore.dev> <128015.rc658218312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128015#discussion_r659178869
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32067,4 +32067,23 @@ in
>    zthrottle = callPackage ../tools/misc/zthrottle { };
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +

> Please sort this into a fitting category and sort there alphabetically.

Thanks; sorted under develepment/libraries/science/math.
