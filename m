From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.coreutils-musl: change pname to not break `nix-env`
Date: Mon, 09 Oct 2023 09:05:48 +0000
Message-ID: <259934.c1752606795@nixpkgs.nixlore.dev>
In-Reply-To: <259934@nixpkgs.nixlore.dev>
References: <259934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259934#issuecomment-1752606795
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a consequence the Ci won't work, nor will the packages be built by hydra.
