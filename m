From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Mon, 30 May 2022 02:49:02 +0000
Message-ID: <175128.rc884381854@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884381854
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -1,30 +1,142 @@
> [...]
> +     `Esc` or another function key. If you are unsure and don't see
> +     it on the early boot screen, you can search online for your computers
> +     brand, model followed by "boot from usb".
> +     The computer might not even have that feature, so you have to go into the
> +     BIOS/UEFI settings to change the boot order. Again, search online for
> +     details about your specific computer model.
> +
> +     For Apple computers with Intel processor press and hold the `⌥`

```suggestion
     For Apple computers with Intel processors press and hold the <kbd>⌥</kbd>
```
