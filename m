From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kdeApplications: 20.08.1 -> 20.08.2
Date: Thu, 29 Oct 2020 05:31:57 +0000
Message-ID: <101906.rc513986269@nixpkgs.nixlore.dev>
In-Reply-To: <101906.rc513444174@nixpkgs.nixlore.dev>
References: <101906@nixpkgs.nixlore.dev> <101906.rc513444174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101906#discussion_r513986269
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21618,7 +21618,7 @@ in
>      kaddressbook kalzium kapptemplate kapman kate katomic
>      kblackbox kblocks kbounce
>      kcachegrind kcalc kcharselect kcolorchooser
> -    kdenlive kdf kdialog kdiamond
> +    kdeconnect-kde kdenlive kdf kdialog kdiamond

Sure, so either this PR or the other needs to be changed depending on which is merged first - there really is no way around that.
