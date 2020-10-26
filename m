From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.wingpanel-indicator-bluetooth: 2.1.5 -> 2020-10-01
Date: Mon, 26 Oct 2020 18:29:33 +0000
Message-ID: <101785.rc512180246@nixpkgs.nixlore.dev>
In-Reply-To: <101785.rc512178278@nixpkgs.nixlore.dev>
References: <101785@nixpkgs.nixlore.dev> <101785.rc512178278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101785#discussion_r512180246
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/bluetooth/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/bluetooth/default.nix
> @@ -18,13 +18,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "elementary";
>      repo = pname;
> -    rev = version;
> -    sha256 = "sha256-txEjChutJCse/WjgQEfo+MSeeGWdpHUABGCsAqK6i3o=";
> +    rev = "95c05e6c44404ff13e506fe487ffab177d422bcf";
> +    sha256 = "sha256-txEjChutJCse/WjgQEfo+MSeeGWdpHUABGCsAqK7i3o=";

_also, why do both git and GitHub show the hash as changed if it is, in fact, the same..._
