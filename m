From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation fails when pinning the nixpkgs flake to the one used to build the system
Date: Tue, 23 Feb 2021 12:42:21 +0000
Message-ID: <114112.c784174258@nixpkgs.nixlore.dev>
In-Reply-To: <114112@nixpkgs.nixlore.dev>
References: <114112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114112#issuecomment-784174258
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, it was an exceptionally stupid copy-paste mistake. It's `nix.registry.nixpkgs.flake`, not `registry.nixpkgs.flake`. Sorry for opening the issue.
