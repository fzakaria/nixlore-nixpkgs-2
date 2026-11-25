From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-vscode-marketplace, nix-prefetch-openvsx: init at 0.1.0
Date: Wed, 25 Nov 2026 21:11:43 +0000
Message-ID: <161369.c7174739644@nixpkgs.nixlore.dev>
In-Reply-To: <161369@nixpkgs.nixlore.dev>
References: <161369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161369#issuecomment-7174739644
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


- Move the three new top-level packages into `pkgs/by-name`, as required for new `callPackage` packages.
