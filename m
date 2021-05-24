From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscordctl: 1.7.1 -> 2.0.0
Date: Mon, 24 May 2021 02:02:36 +0000
Message-ID: <124211.c846680938@nixpkgs.nixlore.dev>
In-Reply-To: <124211@nixpkgs.nixlore.dev>
References: <124211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124211#issuecomment-846680938
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed dead code from the source patching (`nix=yes`) and moved patching to the `patch` phase, as in #124214.
