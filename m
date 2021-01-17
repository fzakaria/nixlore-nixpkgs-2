From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: pkgconfig -> pkg-config
Date: Sun, 17 Jan 2021 07:46:24 +0000
Message-ID: <109595.r569993965@nixpkgs.nixlore.dev>
In-Reply-To: <109595@nixpkgs.nixlore.dev>
References: <109595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109595#pullrequestreview-569993965
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind undoing the changes to ` pkgs/tools/misc/microplane/deps.nix` , I think the new line is causing the three re-builds

Otherwise LGTM
