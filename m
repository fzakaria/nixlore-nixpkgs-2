From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codeberg-cli: Init at 0.3.5
Date: Sun, 21 May 2023 12:53:07 +0000
Message-ID: <215987.c1556172827@nixpkgs.nixlore.dev>
In-Reply-To: <215987@nixpkgs.nixlore.dev>
References: <215987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215987#issuecomment-1556172827
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, there are several things that we need to fix before this is mergeable. First, you made some accidental formatting to the `maintainer-list.nix` file, which you need to remove. Secondly you need to squash the commits so that this PR is only two commits, one where you add yourself as maintainer and one where you add the package. If you are unsure on how to do these task with git, I'm available on matrix for help. https://matrix.to/#/#community:nixos.org
