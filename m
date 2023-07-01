From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sat, 01 Jul 2023 21:28:01 +0000
Message-ID: <177578.c1616142876@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#issuecomment-1616142876
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've re-pushed the branch with changes that include renaming everything to `godot3` instead of just `godot`, to fully distinguish from Godot 4, as well as fixes to allow the existing software packages built upon godot3 to build and run.  These include pixelorama, lorien, gdtoolkit, and oh-my-git.
