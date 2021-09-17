From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squeekboard: fix build with rust 1.54
Date: Fri, 17 Sep 2021 23:01:28 +0000
Message-ID: <138307.rc711392230@nixpkgs.nixlore.dev>
In-Reply-To: <138307.rc711254056@nixpkgs.nixlore.dev>
References: <138307@nixpkgs.nixlore.dev> <138307.rc711254056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138307#discussion_r711392230
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/squeekboard/default.nix b/pkgs/applications/accessibility/squeekboard/default.nix
> @@ -37,6 +38,14 @@ stdenv.mkDerivation rec {
>      sha256 = "0148ynzmapxfrlccikf20ikmi0ssbkn9fl5wi6nh6azflv50pzzn";
>    };

Added.
