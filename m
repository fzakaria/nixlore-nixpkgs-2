From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_swaylock-fancy:_2020-02-22_=E2=86=92_2021-10-11?=
Date: Thu, 28 Oct 2021 18:46:31 +0000
Message-ID: <143030.rc738659907@nixpkgs.nixlore.dev>
In-Reply-To: <143030.rc736844118@nixpkgs.nixlore.dev>
References: <143030@nixpkgs.nixlore.dev> <143030.rc736844118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143030#discussion_r738659907
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/lock-fancy.nix b/pkgs/applications/window-managers/sway/lock-fancy.nix
> @@ -22,7 +22,7 @@ in stdenv.mkDerivation rec {
>      owner = "Big-B";
>      repo = "swaylock-fancy";
>      rev = "265fbfb438392339bf676b0a9dbe294abe2a699e";

Weird, I did change the rev in [this commit](https://github.com/NixOS/nixpkgs/pull/143030/commits/6cff8008f3ac27aa9b1a1b19d76fbb1dd35c8a89). I don't know why it's not showing up in the *Files changed*.
