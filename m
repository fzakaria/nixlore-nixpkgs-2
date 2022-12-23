From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd/iso-image: honor EFI boot timeout
Date: Fri, 23 Dec 2022 18:46:26 +0000
Message-ID: <204669.rc1056569946@nixpkgs.nixlore.dev>
In-Reply-To: <204669.rc1056569382@nixpkgs.nixlore.dev>
References: <204669@nixpkgs.nixlore.dev> <204669.rc1056569382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204669#discussion_r1056569946
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix.orig b/nixos/modules/installer/cd-dvd/iso-image.nix.orig
> @@ -0,0 +1,823 @@
> +# This module creates a bootable ISO image containing the given NixOS

🤦‍♂️ sorry
