From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovim-nightly (darwin)
Date: Mon, 01 May 2023 14:10:57 +0000
Message-ID: <229275.c1529754511@nixpkgs.nixlore.dev>
In-Reply-To: <229275@nixpkgs.nixlore.dev>
References: <229275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229275#issuecomment-1529754511
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as this deals with nightly there is no urgency and I would wait for Roberto's answer. No need to churn commits on nixpkgs for unrelease software.

The patch could also go the neovim's flake or the neovim-overlay flake but likewise I would avoid churn and wait for roberto's answer. Meanwhile people can pin the version of the flake until the issue gets resolved.
