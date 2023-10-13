From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/kubo: various improvements
Date: Fri, 13 Oct 2023 21:49:14 +0000
Message-ID: <259792.c1762273658@nixpkgs.nixlore.dev>
In-Reply-To: <259792@nixpkgs.nixlore.dev>
References: <259792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259792#issuecomment-1762273658
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should run `nix-build -A kubo.tests` as that runs all tests, not just the VM tests.
