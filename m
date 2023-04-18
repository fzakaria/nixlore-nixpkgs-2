From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] base16384: init at 2.2.2
Date: Tue, 18 Apr 2023 02:20:54 +0000
Message-ID: <221060.rc1169421869@nixpkgs.nixlore.dev>
In-Reply-To: <221060@nixpkgs.nixlore.dev>
References: <221060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221060#discussion_r1169421869
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1423,6 +1423,8 @@ with pkgs;
>  
>    asleap = callPackage ../tools/networking/asleap { };
>  
> +  base16384 = callPackage ../tools/text/base16384 { };

there is a merge conflict
