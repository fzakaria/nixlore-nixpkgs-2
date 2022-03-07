From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add ofek
Date: Mon, 07 Mar 2022 05:07:25 +0000
Message-ID: <163088.c1060198939@nixpkgs.nixlore.dev>
In-Reply-To: <163088@nixpkgs.nixlore.dev>
References: <163088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163088#issuecomment-1060198939
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `default.nix` file should be called from `pkgs/top-level/python-packages.nix` otherwise it cannot be used
