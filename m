From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Netclient: init at 0.20.3
Date: Sun, 16 Jul 2023 14:03:41 +0000
Message-ID: <243726.r1531749047@nixpkgs.nixlore.dev>
In-Reply-To: <243726@nixpkgs.nixlore.dev>
References: <243726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243726#pullrequestreview-1531749047
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just noticed, meta is missing maintainers

[contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md): `meta.maintainers must be set.`

If you will be the maintainer, you must also add yourself to maintainers/maintainer-list.nix (if not already)
This commit must be a separate commit with message `maintainers: add <name>`
