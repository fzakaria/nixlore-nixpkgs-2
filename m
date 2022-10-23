From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-output-monitor: set meta.mainProgram
Date: Sun, 23 Oct 2022 13:30:03 +0000
Message-ID: <197145.c1288113798@nixpkgs.nixlore.dev>
In-Reply-To: <197145@nixpkgs.nixlore.dev>
References: <197145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197145#issuecomment-1288113798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't really do ``nix run nixpkgs#nix-output-manager`` because you need to pipe something into it.
