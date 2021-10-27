From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_swaylock-fancy:_2020-02-22_=E2=86=92_2021-10-11?=
Date: Wed, 27 Oct 2021 12:57:50 +0000
Message-ID: <143030.rc737438210@nixpkgs.nixlore.dev>
In-Reply-To: <143030.rc736844118@nixpkgs.nixlore.dev>
References: <143030@nixpkgs.nixlore.dev> <143030.rc736844118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143030#discussion_r737438210
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/lock-fancy.nix b/pkgs/applications/window-managers/sway/lock-fancy.nix
> @@ -22,7 +22,7 @@ in stdenv.mkDerivation rec {
>      owner = "Big-B";
>      repo = "swaylock-fancy";
>      rev = "265fbfb438392339bf676b0a9dbe294abe2a699e";

the rev wasn't changed so the newer rev isn't fetched.
