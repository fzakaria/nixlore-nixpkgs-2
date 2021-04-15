From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gems: Added mime info path for mimemagic
Date: Thu, 15 Apr 2021 18:25:57 +0000
Message-ID: <117702.c820639997@nixpkgs.nixlore.dev>
In-Reply-To: <117702@nixpkgs.nixlore.dev>
References: <117702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117702#issuecomment-820639997
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: attribute 'mimemagic' at /nix/store/pqgaklshxjj2ji6wwya38cifw4xqn4fh-master/master/pkgs/development/ruby-modules/gem-config/default.nix:397:3 already defined at /nix/store/pqgaklshxjj2ji6wwya38cifw4xqn4fh-master/master/pkgs/development/ruby-modules/gem-config/default.nix:167:3

I am seeing this issue as well when trying to `nix search nixpkgs/master ...` after this PR.
