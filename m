From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaysettings: init at 0.3.0
Date: Fri, 01 Jul 2022 05:21:37 +0000
Message-ID: <175197.rc911622841@nixpkgs.nixlore.dev>
In-Reply-To: <175197.rc911580775@nixpkgs.nixlore.dev>
References: <175197@nixpkgs.nixlore.dev> <175197.rc911580775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175197#discussion_r911622841
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swaysettings/default.nix b/pkgs/applications/misc/swaysettings/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  nativeBuildInputs = [
> +    appstream-glib
> +    desktop-file-utils
> +    gettext
> +    meson
> +    ninja
> +    pkg-config
> +    python3Full

corrected
