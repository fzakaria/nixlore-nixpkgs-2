From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mantle: init at 0.0.21
Date: Sun, 13 Dec 2026 10:05:42 +0000
Message-ID: <595357.c7670251042@nixpkgs.nixlore.dev>
In-Reply-To: <595357@nixpkgs.nixlore.dev>
References: <595357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595357#issuecomment-7670251042
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to Nixpkgs. Unfortunately, this package doesn't yet meet the requirements for inclusion outlined in [pkgs/README.md](https://github.com/NixOS/Nixpkgs/tree/master/pkgs/README.md) --- specifically, they say that the project should be mature, likely to be long-lasting, and have a realistic chance at being used by other people. At this point that can't be confidently said. For this reason I will close this PR for the time being.

Do you think that this could be better suited for the [Nix User Repository](https://github.com/nix-community/NUR) for the time being? Alternatively, you could make your own public repo with a `flake.nix` file, which anyone can easily incorporate into their config. The beauty of Nix is that it's incredibly easy to make and use your own packages; not everything needs to be in Nixpkgs :)

You are of course welcome to reopen this or make a new PR once the package grows more. Hope to see you here again!
