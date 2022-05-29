From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sun, 29 May 2022 21:36:21 +0000
Message-ID: <175128.rc884327144@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884327144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-usb.section.md b/nixos/doc/manual/installation/installing-usb.section.md
> @@ -1,31 +1,54 @@
> [...]
> +Etcher is a popular and user-friendly tool. It works on Linux, Windows and macOS.
> +
> +Download it from [balena.io](https://www.balena.io/etcher/), start the program,
> +select the downloaded NixOS ISO, then select the USB flash drive and flash it.
> +
> +::: {.warning}
> +Etcher reports errors and usage statistics by default, which can be disabled in
> +the settings. Some users might not like that.

```suggestion
the settings.
```
