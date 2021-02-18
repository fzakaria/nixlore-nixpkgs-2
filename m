From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] installer: split sd cards -> base for bespoke sd images
Date: Thu, 18 Feb 2021 14:03:12 +0000
Message-ID: <110827.rc578441050@nixpkgs.nixlore.dev>
In-Reply-To: <110827.patch.3c744bf68d0d@nixpkgs.nixlore.dev>
References: <110827@nixpkgs.nixlore.dev> <110827.patch.3c744bf68d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110827#discussion_r578441050
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-installer.nix b/nixos/modules/installer/sd-card/sd-image-aarch64-new-kernel-installer.nix
> @@ -0,0 +1,6 @@
> +{

shouldn't this file be in the previous commit?
