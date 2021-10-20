From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tonelib-gfx: 4.6.6 -> 4.7.0
Date: Wed, 20 Oct 2021 12:06:46 +0000
Message-ID: <142259.rc732705773@nixpkgs.nixlore.dev>
In-Reply-To: <142259.rc732329337@nixpkgs.nixlore.dev>
References: <142259@nixpkgs.nixlore.dev> <142259.rc732329337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142259#discussion_r732705773
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tonelib-gfx/default.nix b/pkgs/applications/audio/tonelib-gfx/default.nix
> @@ -1,65 +1,61 @@
> [...]
> +    libXcursor
> +    libXinerama
> +    libXrandr
> +    libXrender
> +    libjack2
>    ];
>  
>    unpackPhase = ''

I offered at the beginning of sourceRoot, be good if you think)
