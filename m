From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-install: build system using local nix store first
Date: Wed, 30 Jun 2021 02:36:31 +0000
Message-ID: <128698.c871051786@nixpkgs.nixlore.dev>
In-Reply-To: <128698@nixpkgs.nixlore.dev>
References: <128698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128698#issuecomment-871051786
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, wanted to make a nixos test, but it looks like creating new paths within the sandbox is very tricky. Even instantiatiation fails.
