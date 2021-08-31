From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: allow extra Lua packages
Date: Tue, 31 Aug 2021 20:19:49 +0000
Message-ID: <136315.c909601643@nixpkgs.nixlore.dev>
In-Reply-To: <136315@nixpkgs.nixlore.dev>
References: <136315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136315#issuecomment-909601643
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks useful, could you add a test in pkgs/applications/editors/neovim/tests.nix ? (check that a specified lua package was loaded for instance)
