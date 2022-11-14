From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] evcc: init at 0.107.0; nixos/evcc: init; nixos/tests/evcc: init
Date: Mon, 14 Nov 2022 01:11:53 +0000
Message-ID: <131475.c1312917347@nixpkgs.nixlore.dev>
In-Reply-To: <131475@nixpkgs.nixlore.dev>
References: <131475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131475#issuecomment-1312917347
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reworked to use `fetchNpmDeps` and removed the large node-packages.nix file. Readded the release notes.
