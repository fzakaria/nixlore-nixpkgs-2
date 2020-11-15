From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Paperwork 2.0
Date: Sun, 15 Nov 2020 14:41:10 +0000
Message-ID: <102235.rc523767901@nixpkgs.nixlore.dev>
In-Reply-To: <102235.patch.74b9066a3949@nixpkgs.nixlore.dev>
References: <102235@nixpkgs.nixlore.dev> <102235.patch.74b9066a3949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102235#discussion_r523767901
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperwork/paperwork-gtk.nix b/pkgs/applications/office/paperwork/paperwork-gtk.nix
> @@ -10,88 +10,93 @@
> [...]
> -    gtk3
> -    cairo
>      pyxdg
>      dateutil
>      setuptools
>    ];
> 
> +

```suggestion
```
