From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Sun, 23 Jul 2023 14:16:03 +0000
Message-ID: <244907.rc1271455616@nixpkgs.nixlore.dev>
In-Reply-To: <244907.patch.9e39d7d98c74@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.patch.9e39d7d98c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1271455616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/bootloaders.nix b/nixos/modules/system/boot/loader/bootloaders.nix
> @@ -0,0 +1,44 @@
> [...]
> +in
> +{
> +  meta = {
> +    maintainers = with maintainers; [ raitobezarius ];
> +    doc = ./bootloaders.md;
> +  };
> +
> +  # Interface

```suggestion
```
