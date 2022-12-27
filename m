From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: updates
Date: Tue, 27 Dec 2022 03:01:54 +0000
Message-ID: <106055.c1365572318@nixpkgs.nixlore.dev>
In-Reply-To: <106055@nixpkgs.nixlore.dev>
References: <106055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106055#issuecomment-1365572318
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edwtjo Regarding #107032, what is the intended mechanism for setting custom vmoptions? I don't want to have to modify my `flake.nix` where I `import nixpkgs`, I would much prefer to have a package override.
