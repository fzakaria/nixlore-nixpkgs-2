From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.7.5 -> 1.7.7
Date: Tue, 10 Oct 2023 09:19:16 +0000
Message-ID: <260170.c1754795111@nixpkgs.nixlore.dev>
In-Reply-To: <260170@nixpkgs.nixlore.dev>
References: <260170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260170#issuecomment-1754795111
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nix-build -A nixosTests.kubernetes` and `nix build -L ./#containerd.tests.docker` and both worked
