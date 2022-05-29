From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sun, 29 May 2022 21:29:19 +0000
Message-ID: <175128.rc884326495@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884326495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -1,30 +1,147 @@
> [...]
> +     :::
> +
> +3.   Shortly after selecting the appropriate boot drive, you should be
> +     presented with a menu with different installer options. Leave the default
> +     and wait (or press `Enter` to speed up).
> +
> +4.   The graphical images will start their corresponding desktop environment
> +     and the graphical installer, which can take some time. The minimal images

```suggestion
     and the graphical installer. The minimal images
```
It shouldn't really take long and be done in 30 seconds at most.
