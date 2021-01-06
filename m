From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_16: init at 1.16
Date: Wed, 06 Jan 2021 07:39:58 +0000
Message-ID: <107937.rc552415038@nixpkgs.nixlore.dev>
In-Reply-To: <107937.rc550718014@nixpkgs.nixlore.dev>
References: <107937@nixpkgs.nixlore.dev> <107937.rc550718014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107937#discussion_r552415038
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9571,6 +9571,13 @@ in
>      buildPackages = buildPackages // { stdenv = gcc8Stdenv; };
>    });

Done
