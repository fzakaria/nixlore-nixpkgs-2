From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ps-rs: 6.5.0 -> 6.6.0
Date: Thu, 23 Mar 2023 20:39:09 +0000
Message-ID: <222556.rc1146807507@nixpkgs.nixlore.dev>
In-Reply-To: <222556.rc1145692485@nixpkgs.nixlore.dev>
References: <222556@nixpkgs.nixlore.dev> <222556.rc1145692485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222556#discussion_r1146807507
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-ps-rs/default.nix b/pkgs/development/tools/git-ps-rs/default.nix
> @@ -21,7 +21,7 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-4wSm3H+98ZJZ+fZdLYshPKafRkPq98Pv3Lwh9o0be6U=";

I've updated the hash correctly now. Complete mystery why it worked before.
