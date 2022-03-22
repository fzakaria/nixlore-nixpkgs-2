From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] CODEOWNERS: add @NixOS/systemd for systemd files
Date: Tue, 22 Mar 2022 18:24:50 +0000
Message-ID: <164850.rc832494673@nixpkgs.nixlore.dev>
In-Reply-To: <164850.rc831546968@nixpkgs.nixlore.dev>
References: <164850@nixpkgs.nixlore.dev> <164850.rc831546968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164850#discussion_r832494673
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -77,6 +77,12 @@
>  # NixOS integration test driver
>  /nixos/lib/test-driver  @tfc
>  
> +# Systemd
> +/nixos/modules/boot/systemd.nix      @NixOS/systemd @Kloenk
> +/nixos/modules/boot/systemd-*.nix    @NixOS/systemd @Kloenk
> +/nixos/lib/systemd-*.nix             @NixOS/systemd @Kloenk
> +/pkgs/os-specific/linux/systemd      @NixOS/systemd @Kloenk

Done :+1:
