From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Fri, 04 Mar 2022 06:33:53 +0000
Message-ID: <148550.c1058876912@nixpkgs.nixlore.dev>
In-Reply-To: <148550@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#issuecomment-1058876912
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthew-piziak Really? What's the point of this PR if it's possible to compile blender 3 by just changing the url of the current derivation?

Btw, I thought that blender had a `blender-bin` derivation using the binary files provided by the Blender foundation, but I can't find it using `nix search`, am I missing something?
