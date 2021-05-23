From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc, matrix-appservice-slack, mx-puppet-discord: set pname
Date: Sun, 23 May 2021 22:04:28 +0000
Message-ID: <124200.c846630845@nixpkgs.nixlore.dev>
In-Reply-To: <124200@nixpkgs.nixlore.dev>
References: <124200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124200#issuecomment-846630845
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But this does not fix `nix run nixpkgs#mx-puppet-discord`, since the `name` doesn't seem to be changed.
