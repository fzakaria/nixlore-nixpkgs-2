From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.11] nixStable: 2.4 -> 2.3.16
Date: Sat, 27 Nov 2021 18:32:58 +0000
Message-ID: <147511.c980781969@nixpkgs.nixlore.dev>
In-Reply-To: <147511@nixpkgs.nixlore.dev>
References: <147511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147511#issuecomment-980781969
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @reckenrode, this change is only meant to affect 21.11, so, somebody correct me if I'm wrong, but I don't think we will be reverting the installer available for Nix use on other systems.

I think that having the newest release of NixOS using an older version of Nix, while the official site have the latest version can also be surprising. Maybe we should at least have a note somewhere explaining why, for example, a pinned issue on GitHub?
