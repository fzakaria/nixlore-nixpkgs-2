From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Thu, 16 Jun 2022 11:22:30 +0000
Message-ID: <175128.rc898978345@nixpkgs.nixlore.dev>
In-Reply-To: <175128.rc884326495@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.rc884326495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r898978345
X-GitHub-Login: thiagokokada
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

There is also the fact that some people use awfully bad USB pendrives during installation, and this can make the boot time takes a few minutes.
