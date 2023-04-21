From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ruff-lsp: init at 0.0.24
Date: Fri, 21 Apr 2023 08:51:57 +0000
Message-ID: <214720.c1517497442@nixpkgs.nixlore.dev>
In-Reply-To: <214720@nixpkgs.nixlore.dev>
References: <214720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214720#issuecomment-1517497442
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A python3Packages.ruff-lsp --option sandbox false` does succeed on my aarch64-linux machine. So, disable the tests for now?
