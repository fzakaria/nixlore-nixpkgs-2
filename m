From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitkraken: 7.4.1 -> 7.5.0
Date: Sat, 23 Jan 2021 19:38:09 +0000
Message-ID: <110561.c766167496@nixpkgs.nixlore.dev>
In-Reply-To: <110561@nixpkgs.nixlore.dev>
References: <110561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110561#issuecomment-766167496
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 is [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/gitkraken/default.nix#L93-L94) even needed? The [desktop file](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/gitkraken/default.nix#L68-L76) is created manually so there's not really a reason to substitute it.
