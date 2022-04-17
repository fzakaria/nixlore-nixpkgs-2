From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.72.0 -> 2.72.1
Date: Sun, 17 Apr 2022 13:49:47 +0000
Message-ID: <168747.c1100880149@nixpkgs.nixlore.dev>
In-Reply-To: <168747@nixpkgs.nixlore.dev>
References: <168747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168747#issuecomment-1100880149
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it fails on [`aarch64-darwin`](https://logs.nix.ci/?attempt_id=6d86562b-2f8e-4abc-9272-06361aa48f3b&key=nixos%2Fnixpkgs.168747).

We should also remove the Darwin revert patch.
