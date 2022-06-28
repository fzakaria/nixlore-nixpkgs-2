From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] jenkins: 2.332.3 -> 2.346.1
Date: Tue, 28 Jun 2022 14:08:54 +0000
Message-ID: <179446.c1168776159@nixpkgs.nixlore.dev>
In-Reply-To: <179446@nixpkgs.nixlore.dev>
References: <179446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179446#issuecomment-1168776159
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg hit https://github.com/NixOS/nix/issues/6572 (`error: derivation '/nix/store/jyk9h816b53dxdv2sapk92gwwgig4xg5-local-cmds.drv' requires non-existent output 'out' from input derivation '/nix/store/09dbr3lm7h16yqb3ga0sn596mlrj9jrb-nix-2.8.1.drv'`).
