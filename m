From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.markdown-preview-nvim doesn't build after an update because of a missing node dependency
Date: Tue, 31 May 2022 11:34:08 +0000
Message-ID: <175524.c1142015619@nixpkgs.nixlore.dev>
In-Reply-To: <175524@nixpkgs.nixlore.dev>
References: <175524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175524#issuecomment-1142015619
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The changes made afterwards in pkgs/development/node-packages/node-packages.nix should have detected the breakge though (so no nixpkgs-reviews was run ?).

The breakage was detected: https://github.com/NixOS/nixpkgs/pull/175488#issuecomment-1141444202
