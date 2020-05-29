From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mini-graph-card: init at v0.9.3; mini-media-player: init at v1.8.1
Date: Fri, 29 May 2020 06:31:21 +0000
Message-ID: <89136.r420684520@nixpkgs.nixlore.dev>
In-Reply-To: <89136@nixpkgs.nixlore.dev>
References: <89136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89136#pullrequestreview-420684520
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry but 8000 lines of nix expressions for two simple home-assistant costum cards is too much. I would say either you can add those modules to our common `pkgs/development/node-packages`node-modules` directory or they can be distributed in a separate repository (NUR?).
