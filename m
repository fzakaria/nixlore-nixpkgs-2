From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.fast_excel: add initial support
Date: Thu, 05 Jan 2023 17:16:26 +0000
Message-ID: <209186.rc1062707879@nixpkgs.nixlore.dev>
In-Reply-To: <209186.patch.6f59b0f456f9@nixpkgs.nixlore.dev>
References: <209186@nixpkgs.nixlore.dev> <209186.patch.6f59b0f456f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209186#discussion_r1062707879
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -161,6 +161,10 @@ in
>    exiv2 = attrs: {
>      buildFlags = [ "--with-exiv2-lib=${exiv2}/lib" "--with-exiv2-include=${exiv2.dev}/include" ];
>    };
> +

```suggestion
 
```
