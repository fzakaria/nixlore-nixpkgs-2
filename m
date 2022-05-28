From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sat, 28 May 2022 23:16:42 +0000
Message-ID: <175128.rc884188189@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884188189
X-GitHub-Login: samueldr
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

```suggestion
     can stick to either GNOME or Plasma. They are quite different from their
```

Quiet is silent.

```suggestion
     can stick to either GNOME or Plasma. They are quite different in their
```

I don't think "different from their design" is proper english, but I'm also an english-as-a-second-language person...
