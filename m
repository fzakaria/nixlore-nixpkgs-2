From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sayonara: 1.6.0-beta6 -> 1.6.0-beta7
Date: Fri, 16 Apr 2021 22:26:30 +0000
Message-ID: <119518.c821630768@nixpkgs.nixlore.dev>
In-Reply-To: <119518@nixpkgs.nixlore.dev>
References: <119518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119518#issuecomment-821630768
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I prefer `maintainers/scripts/update.nix`, which does need `passthru.updateScript` defined.

The nix-update tool does also not require it. I use it for updating all my packages and they do not have the passthru.
