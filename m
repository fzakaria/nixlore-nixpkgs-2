From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/installer/kexec/kexec-boot.nix: move into nixos/lib, expose `kexec` nixos/release.nix
Date: Thu, 09 Jun 2022 16:25:17 +0000
Message-ID: <177010.rc893719781@nixpkgs.nixlore.dev>
In-Reply-To: <177010.rc893504654@nixpkgs.nixlore.dev>
References: <177010@nixpkgs.nixlore.dev> <177010.rc893504654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177010#discussion_r893719781
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-kexec.section.md b/nixos/doc/manual/installation/installing-kexec.section.md
> @@ -0,0 +1,69 @@
> +# "Booting" into NixOS via kexec (PXE) {#sec-booting-via-kexec}

yes, you're right.
