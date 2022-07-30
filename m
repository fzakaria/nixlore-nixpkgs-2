From: "2gn" <2gn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argparse: init at 2.6
Date: Sat, 30 Jul 2022 04:12:09 +0000
Message-ID: <183713.rc933729314@nixpkgs.nixlore.dev>
In-Reply-To: <183713.rc933587281@nixpkgs.nixlore.dev>
References: <183713@nixpkgs.nixlore.dev> <183713.rc933587281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183713#discussion_r933729314
X-GitHub-Login: 2gn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17043,6 +17043,8 @@ with pkgs;
>    aravis = callPackage ../development/libraries/aravis { };
>  
>    arb = callPackage ../development/libraries/arb {};
> +

I would like to accept these changes, but GitHub says "This diff has recently been updated. Refresh and try again." and I can't merge it. Is it okay if I force-push the changes you suggested in your review?
![image](https://user-images.githubusercontent.com/101851090/181871918-2366b812-2515-414a-9c65-fcad2879bbc2.png)
