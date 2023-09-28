From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: Generate per-plugin config in different languages
Date: Thu, 28 Sep 2023 22:42:44 +0000
Message-ID: <170533.c1740092267@nixpkgs.nixlore.dev>
In-Reply-To: <170533@nixpkgs.nixlore.dev>
References: <170533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170533#issuecomment-1740092267
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's a bad idea after all, there is an implementation in home-manager already. Nixpkgs should focus on basics and my experience with fennel or teal have not been good enough to consider those as "basic" (and adoption doesn't seem widespread either).
I prefer to focus on making lua the default.
