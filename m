From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd-efi: init at 1.1, fwupd: 1.5.12 -> 1.7.1
Date: Mon, 16 Aug 2021 12:45:46 +0000
Message-ID: <133550.rc689504303@nixpkgs.nixlore.dev>
In-Reply-To: <133550.rc688453100@nixpkgs.nixlore.dev>
References: <133550@nixpkgs.nixlore.dev> <133550.rc688453100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133550#discussion_r689504303
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -165,12 +166,13 @@ let
>        pango
>        tpm2-tss
>        efivar

Thanks for spotting! Correct on all 5, of course.
