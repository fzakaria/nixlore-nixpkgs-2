From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workstyle: 0.2.1 -> unstable-2021-05-09
Date: Wed, 07 Jul 2021 12:04:08 +0000
Message-ID: <121628.rc665305973@nixpkgs.nixlore.dev>
In-Reply-To: <121628.rc664674118@nixpkgs.nixlore.dev>
References: <121628@nixpkgs.nixlore.dev> <121628.rc664674118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121628#discussion_r665305973
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/workstyle.nix b/pkgs/applications/window-managers/i3/workstyle.nix
> @@ -10,11 +10,11 @@ rustPlatform.buildRustPackage rec {
>    src = fetchFromGitHub {

Of course, that makes more sense.
