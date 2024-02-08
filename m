From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Thu, 08 Feb 2024 18:09:10 +0000
Message-ID: <244907.rc1483395123@nixpkgs.nixlore.dev>
In-Reply-To: <244907.rc1483361741@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.rc1483361741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1483395123
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-bootloader-options.nix b/nixos/lib/make-bootloader-options.nix
> @@ -0,0 +1,35 @@
> +{ lib }:
> +/* Build a bootloader set of options */

"it definitely should" → should what?
I don't really understand the rest of the sentence of the existing option structure and changes to submodules, I would appreciate you clarifying what you meant.
