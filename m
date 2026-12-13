From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubert: init at 0.8.2
Date: Sun, 13 Dec 2026 10:08:54 +0000
Message-ID: <595063.c7670294574@nixpkgs.nixlore.dev>
In-Reply-To: <595063@nixpkgs.nixlore.dev>
References: <595063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595063#issuecomment-7670294574
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to Nixpkgs. Unfortunately, this package doesn't yet meet the requirements for inclusion outlined in [pkgs/README.md](https://github.com/NixOS/Nixpkgs/tree/master/pkgs/README.md) --- specifically, they say that the project should be mature, likely to be long-lasting, and have a realistic chance at being used by other people. At this point that can't be confidently said. For this reason I will close this PR for the time being.

Do you think that this could be better suited for the [Nix User Repository](https://github.com/nix-community/NUR) for the time being? Alternatively, I see you control the upstream repository. Perhaps including a `flake.nix` file could work well? The beauty of Nix is that it's incredibly easy to make and use your own packages; not everything needs to be in Nixpkgs :)

You are of course welcome to reopen this or make a new PR once the package grows more. Hope to see you here again!
