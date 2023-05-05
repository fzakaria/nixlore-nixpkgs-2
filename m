From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: Use npmConfig and fetchNpmDeps
Date: Fri, 05 May 2023 00:57:10 +0000
Message-ID: <229953.c1535569450@nixpkgs.nixlore.dev>
In-Reply-To: <229953@nixpkgs.nixlore.dev>
References: <229953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229953#issuecomment-1535569450
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite yet. Unfortunately nix-update does not update the `npmDepsHash`. Will probably have to splice the two builds into one.

Tomorrow-ish.
