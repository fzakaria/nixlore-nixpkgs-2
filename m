From: "harendra-kumar" <harendra-kumar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add benchmark support in shellFor
Date: Sun, 01 Nov 2020 17:48:54 +0000
Message-ID: <102323.c720125659@nixpkgs.nixlore.dev>
In-Reply-To: <102323@nixpkgs.nixlore.dev>
References: <102323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102323#issuecomment-720125659
X-GitHub-Login: harendra-kumar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout yes, I have been using it for a while to create a nix-shell for [streamly](https://github.com/composewell/streamly) for running the benchmarks, see [this PR](https://github.com/composewell/streamly/pull/710/files) for the nix expression in use. My initial solution was more complex, but I gave it some soak time and it emerged to be simpler.
