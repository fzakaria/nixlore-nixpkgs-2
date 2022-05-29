From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sun, 29 May 2022 15:27:10 +0000
Message-ID: <175128.rc884288314@nixpkgs.nixlore.dev>
In-Reply-To: <175128.rc884188189@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.rc884188189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884288314
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -1,30 +1,127 @@
> [...]
> -finished booting, it should have detected most of your hardware.
> +5.   Then you have the option to choose a desktop environment. If you want to
> +     create a custom setup with a window manager, you can select "No desktop".
> 
> -The NixOS manual is available by running `nixos-help`.
> +     ::: {.tip}
> +     If you don't have a favorite desktop and don't know which to choose, you
> +     can stick to either GNOME or Plasma. They are quiet different from their

right. "in their design" sounds more correct

i just use "They have a quite different design" now
