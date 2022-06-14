From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamehub: init at 0.16.3-2
Date: Tue, 14 Jun 2022 20:30:14 +0000
Message-ID: <158044.c1155682368@nixpkgs.nixlore.dev>
In-Reply-To: <158044@nixpkgs.nixlore.dev>
References: <158044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158044#issuecomment-1155682368
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There must be an issue with `nixpkgs-review` here. Getting the branch with `gh pr checkout 158044` and building gamehub with `nix-build -A gamehub` or `nix build .#gamehub` both pass compilation.
