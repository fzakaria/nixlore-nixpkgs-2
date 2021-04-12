From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megasync: 4.3.5.0 -> 4.4.0.0
Date: Mon, 12 Apr 2021 03:52:45 +0000
Message-ID: <114776.rc611311618@nixpkgs.nixlore.dev>
In-Reply-To: <114776.rc610230998@nixpkgs.nixlore.dev>
References: <114776@nixpkgs.nixlore.dev> <114776.rc610230998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114776#discussion_r611311618
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
> @@ -24,21 +25,30 @@
> [...]
> +      doxygen
> +      libtool
> +      lsb-release
> +      pkg-config
> +      qttools
> +      swig
> +      unzip
> +    ];

Correct, I just the left bracket sitting on its original place one line below the assignment line.
