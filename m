From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Sun, 04 Dec 2022 15:17:35 +0000
Message-ID: <203641.rc1038987374@nixpkgs.nixlore.dev>
In-Reply-To: <203641.patch.762557423cb3@nixpkgs.nixlore.dev>
References: <203641@nixpkgs.nixlore.dev> <203641.patch.762557423cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203641#discussion_r1038987374
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -41,7 +46,15 @@ In addition to numerous new and upgraded packages, this release has the followin
> 
>  - The module for the application firewall `opensnitch` got the ability to configure rules. Available as [services.opensnitch.rules](#opt-services.opensnitch.rules)
> 
> +<<<<<<< HEAD

O no :C
