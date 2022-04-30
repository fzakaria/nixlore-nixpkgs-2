From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fspy: fix nix-env version parsing
Date: Sat, 30 Apr 2022 17:33:53 +0000
Message-ID: <170966.c1114025040@nixpkgs.nixlore.dev>
In-Reply-To: <170966@nixpkgs.nixlore.dev>
References: <170966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170966#issuecomment-1114025040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-env can't properly parse ``fspy-vX.X.X`` but ``fspy-X.X.X``.
