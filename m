From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Sat, 28 Oct 2023 20:36:49 +0000
Message-ID: <231951.c1783916345@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#issuecomment-1783916345
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius I wouldn't make this depend on that. We only need on GNU config commit. I, for one, still have some some issues with that other PR that are quite independent from what this needs.

Alright, but then, the patch may have to be reflowed (or we need to upgrade gnu-config, and that's 2 commits).
EDIT: I reflowed it in the meantime.
