From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sun, 02 Jul 2023 21:42:34 +0000
Message-ID: <177578.c1616833314@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#issuecomment-1616833314
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since I'm already going to be renaming the all-packages.nix entries for godot, I'm contemplating Sandro's earlier suggestion to put some of the derivations like `godot-headless` and `godot-server` into the `godot` derivation's passthru, and removing them as top-level entries. Are there any downsides to doing this?

None that I know of.
