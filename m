From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mopidy-local: init at 3.1.1
Date: Sun, 18 Oct 2020 12:32:24 +0000
Message-ID: <93400.rc507128282@nixpkgs.nixlore.dev>
In-Reply-To: <93400.rc507001453@nixpkgs.nixlore.dev>
References: <93400@nixpkgs.nixlore.dev> <93400.rc507001453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93400#discussion_r507128282
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21224,8 +21224,7 @@ in
>      mopidy
>      mopidy-gmusic
>      mopidy-iris
> -    mopidy-local-images
> -    mopidy-local-sqlite

Ah, so this is how to deal with removing packages, thanks for pointing that out!
